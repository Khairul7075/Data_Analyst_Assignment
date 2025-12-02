# 01_Time_Converter.py

def convert_minutes(total_minutes):
    hours = total_minutes // 60
    minutes = total_minutes % 60
    return f"{hours} hrs {minutes} minutes"

# Example usage
if __name__ == "__main__":
    sample_values = [130, 45, 200, 0, 75]
    for value in sample_values:
        print(f"{value} minutes → {convert_minutes(value)}")
