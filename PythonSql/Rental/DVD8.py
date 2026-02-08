    import psycopg as psy
import configparser


def connect_postgres():
    config = configparser.ConfigParser()  # Creamos objeto de la biblioteca de configuracion
    config.read("config.ini")
    config_type = "DVDRENTAL"

    with psy.connect(host=config.get(config_type, "Host"),
                     user=config.get(config_type, "User"),
                     port=config.get(config_type, "Port"),
                     dbname=config.get(config_type, "Dbname"),
                     password=config.get(config_type, "Password")) as conn:
        print("Conectando a la base de datos")
        cur = conn.cursor()

        query = '''
            SELECT * FROM pg_indexes
            WHERE indexname = 'idx_rental_inventory_id'
                '''

        conn.commit()
        data = cur.execute(query)
        for row in data:
            print(row)

    return cur, conn


if __name__ == "__main__":
    try:
        cur, conn = connect_postgres()

        if conn:
            cur.close()
            conn.close()
            print("Connection to PostgreSQL database is closed")

    except Exception as e:
        print(f"Error al conectar: {e}")