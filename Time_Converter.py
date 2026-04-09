def time_converter():
    try:
        minutes = int(input("Enter minutes: "))
        hrs = minutes // 60
        mins = minutes % 60
        print(f"{hrs} hrs {mins} minutes")
    except ValueError:
        print("Please enter a valid integer.")

if __name__ == "__main__":
    time_converter()