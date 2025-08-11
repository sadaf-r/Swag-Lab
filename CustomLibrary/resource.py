import openpyxl

def read_excel_data(file_path):
    # Load excel file
    wb = openpyxl.load_workbook(file_path)
    # Pick first active  sheet
    sheet = wb.active
    # Load all header value
    headers = [cell.value for cell in sheet[1]]

    data = {}
    for col, header in enumerate(headers, start=1):
        data[header] = sheet.cell(row=2, column=col).value
    return data

