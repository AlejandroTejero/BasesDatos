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
            INSERT INTO publicacion(titulo, tipo_publicacion, fecha_publicacion, autores, coste)
            VALUES ('Avances en medicina preventiva','Revista','2023-01-15',3,1500.00);
            
            INSERT INTO publicacion(titulo, tipo_publicacion, fecha_publicacion, autores, coste)
            VALUES ('Desarrollos de IA','Congreso','2023-02-01',5,500.00);
            
            INSERT INTO publicacion(titulo, tipo_publicacion, fecha_publicacion, autores, coste)
            VALUES ('Estudios Sociologicos','Revista','2023-03-10',4,1800.00);
            
            INSERT INTO publicacion(titulo, tipo_publicacion, fecha_publicacion, autores, coste)
            VALUES ('Inovaciones en Ingeniería de Software','Congreso','2023-04-05',5,420.00);
            
            INSERT INTO publicacion(titulo, tipo_publicacion, fecha_publicacion, autores, coste)
            VALUES ('Avances en Neurociencia','Revista','2023-04-01',5,2000.00);
            '''
            conn.commit()
            data = cur.execute(query)

            print(data)
            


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
