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
            ALTER TABLE estudiantes
            ADD COLUMN fecha_nacimiento DATE    
            '''

            query2 = 
            '''
            UPDATE estudiantes
            SET fecha_nacimiento = '1998-03-12'
            WHERE matricula = 1001

            UPDATE estudiantes
            SET fecha_nacimiento = '2000-07-22'
            WHERE matricula = 1002

            UPDATE estudiantes
            SET fecha_nacimiento = '2005-02-10'
            WHERE matricula = 1003

            UPDATE estudiantes
            SET fecha_nacimiento = '2003-11-05'
            WHERE matricula = 1004

            UPDATE estudiantes
            SET fecha_nacimiento = '1998-09-30'
            WHERE matricula = 1005

            UPDATE estudiantes
            SET fecha_nacimiento = '2002-01-18'
            WHERE matricula = 1006

            UPDATE estudiantes
            SET fecha_nacimiento = '2002-04-07'
            WHERE matricula = 1007
        
            UPDATE estudiantes
            SET fecha_nacimiento = '2001-06-14'
            WHERE matricula = 1008

            UPDATE estudiantes
            SET fecha_nacimiento = '2004-08-23'
            WHERE matricula = 1009  

            UPDATE estudiantes
            SET fecha_nacimiento = '2003-10-11'
            WHERE matricula = 1010
            '''

            conn.commit()
            data = cur.execute(query)
            data = cur.execute(query2)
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
