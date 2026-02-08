import psycopg
import configparser

def connect_postgres():
    config = configparser.ConfigParser()  # Instanciar el objeto de la biblioteca de configuracion
    config.read("config.ini")
    config_type = "UNIVERSIDAD"

    with psycopg.connect(host=config.get(config_type, "Host"),
                             port=config.get(config_type, "Port"),
                             user=config.get(config_type, "User"),
                             dbname=config.get(config_type, "Dbname"),
                             password=config.get(config_type, "Password")
                             ) as conn:
            print("Conectado a la base de datos")
            cur = conn.cursor()

            query = 
            ''' 
            select p.nombre, p.apellido, p.departamento, pp.id_publicacion, pub.fecha_publicacion
            from profesor as p
            join publicacion_profesores pp on p.idprofesor = pp.idprofesor
            join publicacion pu on pp.id_publicacion = pu.idpublicacion
            '''

            conn.commit()
            data = cur.execute(query)
            print(data)

            for row in data: 
                print(row)

    return cur, conn

if __name__ == "__main__":
    try:
        cur, conn =connect_postgres()
        if conn:
            cur.close()
            conn.close()
            print(f"Connection to PostgreSQL database is closed")
    except Exception as e:
        print(f"Error al conectar: {e}")
