import paramiko
import socket
import select
import threading
from multiprocessing import Process, Event, Value, Array

class SSHTunnel:
	"""SSH Tunnel manager with start/stop interface"""

	def __init__(self, ssh_username, ssh_password, host, port):
		self.ssh_username = ssh_username
		self.ssh_password = ssh_password
		self.host = host
		self.port = port

		self.local_host_b = Array('c', 100)
		self.local_port_b = Value('i', 0)

		self.tunnel_opened = Event()
		self.close_tunnel = Event()
		self.client = None
		self.forward_thread = None

	def _pipe(self, src, dst):
		"""Copy data both ways between sockets"""
		try:
			while True:
				r, w, x = select.select([src, dst], [], [])
				if src in r:
					data = src.recv(1024)
					if len(data) == 0:
						break
					dst.sendall(data)
				if dst in r:
					data = dst.recv(1024)
					if len(data) == 0:
						break
					src.sendall(data)
		finally:
			try:
				src.close()
			except EOFError:
				pass
			try:
				dst.close()
			except EOFError:
				pass

	def _forward_tunnel(self, local_host, local_port, remote_host, remote_port):
		sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
		sock.bind((local_host, local_port))
		gen_host, gen_port = sock.getsockname()
		self.local_host_b.value = gen_host.encode()
		self.local_port_b.value = gen_port
		sock.settimeout(1.0)
		sock.listen(2)

		self.tunnel_opened.set()

		while not self.close_tunnel.is_set():
			try:
				client, addr = sock.accept()
				chan = self.client.get_transport().open_channel(
					"direct-tcpip",
					(remote_host, remote_port),
					client.getsockname()
				)
				threading.Thread(target=self._pipe, args=(client, chan), daemon=True).start()
			except socket.timeout:
				continue

		sock.close()

	def _run_tunnel(self, local_host, local_port, remote_host, remote_port):
		# Connect SSH
		self.client = paramiko.SSHClient()
		self.client.load_system_host_keys()
		self.client.set_missing_host_key_policy(paramiko.RejectPolicy())
		self.client.connect(
			hostname=self.host,
			port=self.port,
			username=self.ssh_username,
			password=self.ssh_password
		)

		# Start forwarding
		self._forward_tunnel(local_host, local_port, remote_host, remote_port)

		# Clean up
		self.client.close()

	def get_local_address(self):
		return self.local_host_b.value.decode(), self.local_port_b.value


	def start(self, local_host, local_port, remote_host, remote_port):
		"""Start the SSH tunnel in a separate process"""

		self.process = Process(
            target=self._run_tunnel,
            args=(local_host, local_port, remote_host, remote_port)
        )

		self.process.start()

        # Wait for the SSH tunnel for up to 30 seconds
		for attempt in range(30):
			if self.tunnel_opened.wait(timeout=1):
				return

			if not self.process.is_alive():
				self.process.join()
				raise RuntimeError(
                    "SSH connection failed. Check your credentials."
                )

        # Stop the process if the connection times out
		if self.process.is_alive():
			self.process.terminate()

		self.process.join()

		raise RuntimeError("SSH connection timed out.")

	
	def stop(self):
		"""Stop the tunnel"""
		self.close_tunnel.set()
		self.process.join()
