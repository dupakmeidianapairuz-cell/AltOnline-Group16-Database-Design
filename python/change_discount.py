import pymysql
import getpass
from sshtunnel import SSHTunnel
from decimal import Decimal, InvalidOperation

group_name = "ht26_2_1dl301_group_16"

def program(mydb):
    print("\n=== AltOnline Change Product Discount ===")

    # 1. Validate product ID
    product_id = input("Enter product ID: ").strip()

    if not product_id.isdecimal():
        print("Invalid input. Product ID must be a positive integer.")
        return
    else:
        product_id = int(product_id)

        if product_id <= 0:
            print("Invalid input. Product ID must be a positive integer.")
            return

    with mydb.cursor() as mycursor:

        # 2. Check whether the product exists
        mycursor.execute(
            """
            SELECT product_id, title, discount_percent
            FROM product
            WHERE product_id = %s
            """,
            (product_id,)
        )

        product = mycursor.fetchone()

        if product is None:
            print("Product not found.")
            return

        # 3. Display current product information
        print("\nProduct ID:", product[0])
        print("Product title:", product[1])
        print(f"Current discount: {product[2]:.2f}%")

        # 4. Enter and validate the new discount
        try:
            new_discount = Decimal(
                input("\nEnter new discount (%): ").strip()
            )

        except InvalidOperation:
            print("Invalid input. Discount must be a number.")
            return

        if not new_discount.is_finite():
            print("Invalid input. Discount must be a finite number.")
            return

        if not 0 <= new_discount <= 100:
            print("Invalid discount. Discount must be between 0 and 100.")
            return

        if new_discount.as_tuple().exponent < -2:
            print("Discount must have at most two decimal places.")
            return

        print(f"New discount: {new_discount:.2f}%")


        # 5. Check whether the discount has changed
        if new_discount == product[2]:
            print("The discount is already set to this value.")
            return

        # 6. Confirm the discount change
        confirmation = input(
            "\nConfirm discount change (y/n): "
        ).strip().lower()

        if confirmation != "y":
            print("Discount change cancelled.")
            return


        # 7. Update the product discount
        try:
            mycursor.execute(
                """
                UPDATE product
                SET discount_percent = %s
                WHERE product_id = %s
                  AND discount_percent = %s
                """,
                (new_discount, product_id, product[2])
            )

            if mycursor.rowcount != 1:
                mydb.rollback()
                print("Update failed. Product data may have changed.")
                return

            mydb.commit()

            print("\nDiscount updated successfully.")
            print(f"Previous discount: {product[2]:.2f}%")
            print(f"Current discount: {new_discount:.2f}%")

        except pymysql.MySQLError as error:
            mydb.rollback()
            print("Database error:", error)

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