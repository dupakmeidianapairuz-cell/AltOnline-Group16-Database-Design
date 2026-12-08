
import pymysql
import getpass
from sshtunnel import SSHTunnel

group_name = "ht26_2_1dl301_group_16"


def program(mydb):
    mycursor = mydb.cursor()

    mycursor.execute("SELECT DATABASE()")
    print("Connected to:", mycursor.fetchone()[0])

    mycursor.execute("SHOW TABLES")
    print("\nDatabase tables:")

    for x in mycursor:
        print(x[0])

    mycursor.execute("SELECT COUNT(*) FROM product")
    print("\nTotal products:", mycursor.fetchone()[0])

    mycursor.close()


def db_connect(host, port):
    group_password = getpass.getpass(
        "Enter your MySQL group password: "
    )

    mydb = pymysql.connect(
        database=group_name,
        user=group_name,
        password=group_password,
        host=host,
        port=port
    )

    try:
        program(mydb)
    finally:
        mydb.close()


if __name__ == '__main__':
    ssh_username = input("Enter your Studium username: ")
    ssh_password = getpass.getpass("Enter your Studium password A: ")

    tunnel = SSHTunnel(
        ssh_username, ssh_password, 'fries.it.uu.se', 22
    )

    tunnel.start(
        local_host='127.0.0.1',
        local_port=0,
        remote_host='127.0.0.1',
        remote_port=3306
    )

    try:
        local_host, local_port = tunnel.get_local_address()
        db_connect(local_host, local_port)
    finally:
        tunnel.stop()
