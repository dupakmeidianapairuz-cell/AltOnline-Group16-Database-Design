
import pymysql
import getpass
from sshtunnel import SSHTunnel

group_name = "ht26_2_1dl301_group_16"





def program(mydb):
    print("\n=== AltOnline Department Browser ===")

    
    department_id = input("Enter department ID: ").strip()

    if not department_id.isdecimal():
        print("Invalid input. Department ID must be a positive integer.")
        return
    else:
        department_id = int(department_id)

        if department_id <= 0:
            print("Invalid input. Department ID must be a positive integer.")
            return

    with mydb.cursor() as mycursor:

        # 1. Check whether the department exists
        mycursor.execute(
            """
            SELECT department_id, title
            FROM department
            WHERE department_id = %s
            """,
            (department_id,)
        )

        department = mycursor.fetchone()

        if department is None:
            print("Department not found.")
            return

        print("\nDepartment ID:", department[0])
        print("Department title:", department[1])

        # 2. Find immediate child departments
        mycursor.execute(
            """
            SELECT department_id, title
            FROM department
            WHERE parent_department_id = %s
            ORDER BY department_id
            """,
            (department_id,)
        )

        children = mycursor.fetchall()

        # 3. Non-leaf department
        if children:
            print("\nNon-leaf department")
            print("Child departments:")
            print("-" * 50)

            print(f"{'Department ID':<15} {'Title'}")
            print("-" * 50)

            for child in children:
                print(f"{child[0]:<15} {child[1]}")

        # 4. Leaf department
        else:
            print("\nLeaf department")

            mycursor.execute(
                """
                SELECT
                    product_id,
                    title,
                    ROUND(
                        base_price_ex_vat
                        * (1 - discount_percent / 100.0)
                        * (1 + vat_percent / 100.0),
                        2
                    ) AS current_retail_price_sek
                FROM product
                WHERE department_id = %s
                ORDER BY product_id
                """,
                (department_id,)
            )

            products = mycursor.fetchall()

            if not products:
                print("No products available in this department.")
            else:
                print("Products:")
                print("-" * 65)

                print(
                    f"{'Product ID':<12} "
                    f"{'Title':<30} "
                    f"{'Retail price (SEK)':>18}"
                )

                print("-" * 65)

                for product in products:
                    print(
                        f"{product[0]:<12} "
                        f"{product[1]:<30} "
                        f"{product[2]:>18,.2f}"
                    )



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

    except pymysql.MySQLError as error:
        print("Database error:", error)

    finally:
        mydb.close()


if __name__ == '__main__':
    ssh_username = input("Enter your Studium username: ")
    ssh_password = getpass.getpass("Enter your Studium password A: ")

    tunnel = SSHTunnel(
        ssh_username, ssh_password, 'fries.it.uu.se', 22
    )

    
    try:
        tunnel.start(
            local_host='127.0.0.1',
            local_port=0,
            remote_host='127.0.0.1',
            remote_port=3306
        )

    except RuntimeError as error:
        print("Connection error:", error)
        raise SystemExit(1)


    try:
        local_host, local_port = tunnel.get_local_address()
        db_connect(local_host, local_port)

    except pymysql.MySQLError as error:
        print("Database error:", error)

    finally:
        tunnel.stop()
