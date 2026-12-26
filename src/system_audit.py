import platform
import socket
import getpass

from datetime import datetime

def collect_system_info():
     system_info = {

        "Hostname": socket.gethostname(),

        "Current User": getpass.getuser(),

        "Operating System": platform.system(),

        "Operating System Release": platform.release(),

        "Architecture": platform.machine(),

        "Python Version": platform.python_version(),

        "Date and Time": datetime.now().astimezone().strftime(
            "%Y-%m-%d %H:%M:%S"
        )
     }

     return system_info

def main():

    print("=" * 40)

    print("LINUX SYSTEM AUDIT TOOL")

    print("=" * 40)

    information = collect_system_info()

    for key, value in information.items():
        
         print(f"{key}: {value}")

if __name__ == "__main__":

    main()