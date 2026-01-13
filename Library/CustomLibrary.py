from docx import Document
import openpyxl
from robot.libraries.BuiltIn import BuiltIn
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.common.keys import Keys
import time
import requests
import win32com.client as win32
import os
from selenium.webdriver.common.action_chains import ActionChains
import pyautogui
import allure
import subprocess
from PyPDF2 import PdfReader
import pygetwindow as gw
import pyperclip
import pandas as pd
from datetime import date, datetime
import random
import string


class CustomLibrary(object):

        def __init__(self):
                pass
        @property
        def _sel_lib(self):
            return BuiltIn().get_library_instance('SeleniumLibrary')

        @property
        def _driver(self):
            return self._sel_lib.driver

        def open_chrome_browser(self,url):
            """Return the True if Chrome browser opened """
            selenium = BuiltIn().get_library_instance('SeleniumLibrary')
            try:
                options = webdriver.ChromeOptions()
                options.add_argument('--disable-gpu')
                options.add_argument("disable-extensions")
                options.add_argument('--ignore-ssl-errors=yes')
                options.add_argument('--ignore-certificate-errors')
                options.add_argument('--use-fake-ui-for-media-stream')
                options.add_argument('--disable-features=LocalNetworkAccessChecks')
                options.add_experimental_option('prefs', {
                    'credentials_enable_service': False,
                    'profile': {
                        'password_manager_enabled': False
                    }
                })
                options.add_experimental_option("excludeSwitches",["enable-automation","load-extension"])
                selenium.create_webdriver('Chrome',chrome_options=options)
                selenium.go_to(url)
                return True
            except:
                return False
            
        def convert_xls_2_xlsx(self, xls_path, xlsx_path):
            # Create temp xlsx-File
            if os.path.exists(xlsx_path): os.remove(xlsx_path)
            excel = win32.Dispatch("Excel.Application")
            excel.Visible = 0
            wb = excel.Workbooks.Open(xls_path)
            wb.SaveAs(xlsx_path, FileFormat = 51)    #FileFormat = 51 is for .xlsx extension
            wb.Close()

        def get_summary_view_details_from_excel(self, filepath):
            # get the summary vew details from excel file
            workbook = openpyxl.load_workbook(filepath)
            sheet_names = workbook.sheetnames
            # Choose the sheet by index (e.g., the first sheet)
            selected_sheet = workbook[sheet_names[0]]
            key1 = selected_sheet['A4'].value
            key2 = selected_sheet['B4'].value
            key3 = selected_sheet['C4'].value
            key4 = selected_sheet['D4'].value
            key5 = selected_sheet['E4'].value
            key6 = selected_sheet['F4'].value
            # # Accessing values using row and column indices
            summary_keys = [str(key1), str(key2), str(key3), str(key4), str(key5), str(key6)]
            # Assuming the row index is 4 (0-based) since you are trying to access row 5
            value1 = selected_sheet['A5'].value
            value2 = selected_sheet['B5'].value
            value3 = selected_sheet['C5'].value
            value4 = selected_sheet['D5'].value
            value5 = selected_sheet['E5'].value
            value6 = selected_sheet['F5'].value

            summary_values = [int(value1), int(value2), int(value3), int(value4), int(value5), int(value6)]
            summary = self.create_dictionary_from_two_lists(summary_keys,summary_values)
            summary = {x.replace(' ', ''): v 
                    for x, v in summary.items()}
            return  summary

        def get_project_ids_from_excel(self, filepath, projectids_count):
            # get the project ids from the Excel file
            workbook = openpyxl.load_workbook(filepath)
            # Assuming you want to read values from the first sheet
            sheet = workbook.worksheets[0]
            # Assuming A, B, C, D, E, F are column indices (1-based in openpyxl)
            col_index = 1
            # Assuming the row index is 14 (1-based)
            row_index = 14
            row_index_range = row_index + int(projectids_count)
            project_ids = []
            # Accessing values using row and column indices
            for row_No in range(row_index, row_index_range):
                project_id = sheet.cell(row=row_No, column=col_index).value
                # You can add additional processing here if needed
                # project_id = project_id.replace(' ', '')
                project_ids.append(str(project_id))

            return project_ids

        def create_dictionary_from_two_lists(self,key_list,value_list):
            # using dict() and zip() to convert lists to dictionary
            res = dict(zip(key_list, value_list))
            return  res

        def open_file(self, path):
            os.system(path)

        def print_screen(self):
            pyautogui.FAILSAFE = False
            pyautogui.keyDown("printscreen")
            pyautogui.keyUp("printscreen")
            time.sleep(2)

        def open_headless_chrome(self,url):
            """Return the True if Chrome browser opened """
            selenium = BuiltIn().get_library_instance('SeleniumLibrary')
            options = webdriver.ChromeOptions()
            options.add_argument("--window-size=1440,900")
            options.add_argument('--disable-gpu')
            options.add_argument("disable-extensions")
            options.add_argument("--headless")
            options.add_experimental_option('prefs', {
                'credentials_enable_service': False,
                'profile': {
                    'password_manager_enabled': False
                }
            })
            options.add_experimental_option("excludeSwitches",["enable-automation","load-extension"])
            selenium.create_webdriver('Chrome',chrome_options=options)
            selenium.go_to(url)
        
        def click_using_javascript(self,locator):
            element = self._sel_lib.get_webelement(locator)
            self._driver.execute_script("arguments[0].click();", element)
        
        def javascript_click(self, locator):
            try:
                element = self._sel_lib.get_webelement(locator)
                self._driver.execute_script("arguments[0].click();", element)
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
            
        def get_text_by_using_javascript(self, locator):
            try:
                element = self._sel_lib.get_webelement(locator) 
                return self._driver.execute_script("return arguments[0].textContent;", element)
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")

        def wait_until_time(self,arg):
                time.sleep(int(arg))
            
        def wait_until_element_clickable(self,locator):
            try:
                """ An Expectation for checking that an element is either invisible or not present on the DOM."""
                if locator.startswith("//") or locator.startswith("(//"):
                    WebDriverWait(self._driver, 60).until(EC.element_to_be_clickable((By.XPATH, locator)))
                else:
                    WebDriverWait(self._driver, 60).until(EC.element_to_be_clickable((By.ID, locator)))
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
        
        # def get_ms_excel_row_values_into_dictionary_based_on_key(self,filepath,keyName,sheetName=None):
        #     """Returns the dictionary of values given row in the MS Excel file """
            # workbook = xlrd.open_workbook(filepath)
            # snames = workbook.sheet_names()
            # dictVar = {}
            # if sheetName == None:
            #     sheetName = snames[0]      
            # if self.Verify_the_sheet_in_ms_excel_file(filepath,sheetName) == False:
            #     return dictVar
            # worksheet = workbook.sheet_by_name(sheetName)
            # noofrows = worksheet.nrows
            # dictVar = {}
            # headersList = worksheet.row_values(int(0))
            # for rowNo in range(1,int(noofrows)):
            #     rowValues = worksheet.row_values(int(rowNo))
            #     if str(rowValues[0])!= str(keyName):
            #         continue
            #     for rowIndex in range(0,len(rowValues)):
            #         cell_data = rowValues[rowIndex]
            #         if(str(cell_data) == "" or str(cell_data) == None):
            #             continue                    
            #         cell_data = self.get_unique_test_data(cell_data)
                
            #         dictVar[str(headersList[rowIndex])] = str(cell_data)
            # return dictVar 

        def get_ms_excel_row_values_into_dictionary_based_on_key(self, filepath, keyName, sheetName):
                    """Returns the dictionary of values for a given row in the MS Excel file"""
                    workbook = openpyxl.load_workbook(filepath, data_only=True)
                    dictVar = {}
        
                    if sheetName not in workbook.sheetnames:
                        return dictVar
        
                    worksheet = workbook[sheetName]
        
                    # Read headers from first row
                    headersList = [str(cell.value) if cell.value is not None else "" for cell in worksheet[1]]
        
                    for row in worksheet.iter_rows(min_row=2, values_only=True):
                        if str(row[0]) != str(keyName):  # Compare first column value with keyName
                            continue
        
                        for index, cell_data in enumerate(row):
                            if cell_data is None:
                                continue  # Ignore empty cells
        
                            # **Check if cell contains a date**
                            if isinstance(cell_data, datetime):
                                processed_data = cell_data.strftime("%d-%b-%y")  # Convert to "24-Jun-26" format
                            else:
                                processed_data = str(cell_data)  # Convert all other types to string
                        
                            cell_data = self.generate_unique_test_data(processed_data)
                            cell_data = self.generate_random_test_data(cell_data)
        
                            dictVar[headersList[index]] = cell_data
        
                    return dictVar
        
        def generate_unique_test_data(self,testdata):
            """Returns the unique if data contains unique word """
            # num =''.join(random.choices(string.digits, k=4))
            # ts = time.strftime("%H%M%S")
            # unique_string = str(ts)+str(num)
            ts = datetime.now().strftime("%H%M%S%f")[:-3]
            ts1 = ''.join(random.sample(string.ascii_lowercase, 7))
            unique_string = str(ts)
            unique_string1 = str(ts1)
            testdata = testdata.replace("UNIQUE",unique_string)
            testdata = testdata.replace("Unique",unique_string)
            testdata = testdata.replace("unique",unique_string)
            testdata = testdata.replace("STRING",unique_string1)
            return testdata
 
        def generate_random_test_data(self,testdata):
            """Returns the unique if data contains unique word """
            num =''.join(random.choices(string.digits, k=10))
            unique_string = str(num)
            testdata = testdata.replace("RANDOM",unique_string)
            testdata = testdata.replace("Random",unique_string)
            testdata = testdata.replace("random",unique_string)
            return testdata

        def get_unique_test_data(self,testdata):
            """Returns the unique if data contains unique word """
            ts = time.strftime("%H%M%S")
            unique_string = str(ts)
            testdata = testdata.replace("UNIQUE",unique_string)
            testdata = testdata.replace("Unique",unique_string)
            testdata = testdata.replace("unique",unique_string)
            return testdata

        def Verify_the_sheet_in_ms_excel_file(self,filepath,sheetName):
            """Returns the True if the specified work sheets exist in the specifed MS Excel file else False"""
            # workbook = xlrd.open_workbook(filepath)
            # snames = workbook.sheet_names()
            workbook = openpyxl.load_workbook(filepath)
            snames = workbook.sheetnames
            sStatus = False        
            if sheetName == None:
                return True
            else:
                for sname in snames:
                    if sname.lower() == sheetName.lower():
                        wsname = sname
                        sStatus = True
                        break
                if sStatus == False:
                    print ("Error: The specified sheet: "+str(sheetName)+" doesn't exist in the specified file: " +str(filepath))
            return sStatus
        
        def clear_text_field(self, locator):
            try:
                element = self._sel_lib.get_webelement(locator)
                self._driver.execute_script('arguments[0].value = "";', element)
            except Exception as e:
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")

        def javascript_input_text(self,locator, text):
            try:
                element = self._sel_lib.get_webelement(locator)
                self._driver.execute_script('arguments[0].value = arguments[1];', element, text)
                self._driver.execute_script("arguments[0].dispatchEvent(new Event('input', { bubbles: true }));", element)
                self._driver.execute_script('arguments[0].focus();', element)
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")

        def download_PDF(self, project_folder, filename):
            pdf_url = self._driver.current_url
            response = requests.get(pdf_url)
            file_name = os.path.join(project_folder, filename)
            with open(file_name, 'wb') as f:
                f.write(response.content)
        
        def click_calendar_icon_in_vlms(self, locator):
            try:
                element = self._sel_lib.get_webelement(locator)
                # ActionChains(self._driver).move_by_offset(578, 465).click().perform()
                ActionChains(self._driver).move_to_element_with_offset(element, 67, 0).click().perform()
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")

        def click_element_with_offset(self, locator, x_divide, y_divide):
            try:
                element = self._sel_lib.get_webelement(locator)
                element_size = element.size
                print(element_size)
                print(float(x_divide))
                print(element_size['width'])
                offset_x = element_size['width'] // float(x_divide)
                offset_y = element_size['height'] // float(y_divide)
                print(offset_x, offset_y)
                ActionChains(self._driver).move_to_element_with_offset(element, offset_x, offset_y).click().perform()
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")

        def right_click_element_with_offset(self, locator, x, y):
            try:
                element = self._sel_lib.get_webelement(locator)
                ActionChains(self._driver).move_to_element_with_offset(element, x, y).context_click().perform()
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")

        def edit_document_in_vlms(self, value):
            try:
                # ActionChains(self._driver).move_by_offset(800, 450).click().perform()
                ActionChains(self._driver).send_keys(value).perform()
                ActionChains(self._driver).key_down(Keys.ENTER).key_up(Keys.ENTER).perform()
                time.sleep(3)
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
        
        def click_in_document(self, x, y):
            try:
                ActionChains(self._driver).move_by_offset(x, y).click().perform()
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
        
        def scroll_down_in_document(self, limit):
            try:
                """ moving slder to some extent along x-axis """
                for _ in range(int(limit)):
                    ActionChains(self._driver).key_down(Keys.PAGE_DOWN).key_up(Keys.PAGE_DOWN).perform()
                    # pyautogui.PAUSE = 0.1
                    # pyautogui.FAILSAFE = False
                    # pyautogui.press('enter')
                    # for _ in range(int(notches)):
                    #     pyautogui.press('down')
                time.sleep(3)
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
        
        def scroll_up_in_document(self, limit):
            try:
                """ moving slder to some extent along x-axis """
                for _ in range(int(limit)):
                    ActionChains(self._driver).key_down(Keys.PAGE_UP).key_up(Keys.PAGE_UP).perform()
                time.sleep(3)
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
        
        def switch_to_parent_frame(self):
            self._driver.switch_to.parent_frame()

        def screenshot_page(self,png_name):
            ul = BuiltIn().get_library_instance('SeleniumLibrary')
            path = ul.capture_page_screenshot()
            allure.attach.file(path, name=png_name, attachment_type=allure.attachment_type.JPG)
            return path

        def upload_supporting_documents(self, choosebutton, filepath):
                try:
                    element = self._driver.find_element("xpath", choosebutton)
                    self._driver.execute_script("arguments[0].setAttribute('style', 'top: 0px;');",element)
                    time.sleep(2)
                    element = self._driver.find_element("xpath", choosebutton)
                    element.send_keys(filepath)
                except Exception as e:
                    # If an exception occurs, take a screenshot
                    filename = time.strftime("%H%M%S")
                    self.screenshot_page(filename)
                    raise AssertionError(f"Failed due to: {e}")

        def open_file_and_take_screenshot(self, path, file_name, kill='None', app='None'):
            subprocess.Popen([path], shell=True)
            time.sleep(7)
            screenshot = pyautogui.screenshot()
            cur_time = time.strftime("%H%M%S")
            file = file_name + cur_time+'.png'
            screenshot.save(file)
            if kill!='None': os.system("taskkill /f /im "+ app +".exe")
        
        def add_new_row_values(self, row_values):
            try:
                row_values_list = row_values.split(',')
                for rowIndex in range(0,len(row_values_list)):
                    pyautogui.press('tab')
                    pyautogui.typewrite(row_values_list[rowIndex])
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
        
        def add_table_values(self, header_values, row_values):
            try:
                header_values_list =   header_values.split(',')
                row_values_list =   row_values.split('|')
                for headerIndex in range(0,len(header_values_list)):
                    pyautogui.typewrite(header_values_list[headerIndex])
                    pyautogui.press('right')
                for rowIndex in range(0, len(row_values_list)):
                    row_values_str = str(row_values_list[rowIndex])
                    splitted_row_values =   row_values_str.split(',')
                    for headerIndex in range(0,len(header_values_list)):
                        pyautogui.typewrite(splitted_row_values[headerIndex])
                        pyautogui.press('right')
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
        
        def add_table_to_document(self, document, header_values, row_values):
            # Split header_values and row_values using commas and vertical bars respectively
            header_values_list = header_values.split(',')
            row_values_list = row_values.split('|')
            # Initialize table_data as a list of lists
            table_data = [header_values_list]
            # Populate table_data with row values
            for row_values_str in row_values_list:
                # Split each row_values_str using commas
                splitted_row_values = row_values_str.split(',')
                table_data.append(splitted_row_values)
            # Add a table with the specified number of rows and columns
            table = document.add_table(rows=1, cols=len(header_values_list))
            # Add header row with specified values
            for i, header_value in enumerate(header_values_list):
                table.cell(0, i).text = str(header_value)
            # Add data rows with specified values
            for row_data in table_data[1:]:
                # Add a new row
                row_cells = table.add_row().cells
                # Populate cells in the new row with data
                for i, cell_value in enumerate(row_data):
                    row_cells[i].text = str(cell_value)
            
            # Set style to include borders and grid
            table.style = 'Table Grid'

        def add_row_to_table(self, doc, table_index, data):
            table = doc.tables[table_index]
            new_row = table.add_row()
            row_values_list = data.split(',')
            if len(row_values_list) == len(new_row.cells):
                for col_index, value in enumerate(row_values_list):
                    new_row.cells[col_index].text = value.strip()  # Remove leading and trailing whitespaces
            else:
                raise ValueError("Number of columns in the table and length of row_values_list do not match.")

        def delete_row_from_table(self, doc, table_index, row_index):
            table = doc.tables[table_index]
            row = table.rows[row_index]
            table._tbl.remove(row._element)

        def remove_row(self, doc, row):
            tbl = doc.table._tbl
            tr = row._tr
            tbl.remove(tr)

        def append_table_cell_value(self, doc, table_index, row_index, col_index, data):
            table = doc.tables[table_index]
            cell = table.cell(row_index, col_index)
            cell.text += " " + data

        def delete_table_cell_data(self, doc, table_index, row_index, col_index):
            table = doc.tables[table_index]
            cell = table.cell(row_index, col_index)
            cell.text = ""

        def open_word_file_and_edit(self, path, new_row_values, header_values, row_values, appended_text):
            document = Document(path)
            self.add_row_to_table(document, 0, new_row_values)
            self.delete_row_from_table(document, 0, 2)
            self.add_table_to_document(document, header_values, row_values)
            self.append_table_cell_value(document, 2, 1, 1, appended_text)
            self.delete_table_cell_data(document, 2, 1, 2)
            document.save(path)

        def click_page_down_and_left(self):
            try:
                ActionChains(self._driver).key_down(Keys.PAGE_DOWN).key_up(Keys.PAGE_DOWN).perform()
                time.sleep(2)
                ActionChains(self._driver).key_down(Keys.LEFT).key_up(Keys.LEFT).perform()
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
                           
        def press_keyboard_key(self, key_name):
            try:
                pyautogui.press(key_name)
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
 
        def press_multiple_keyboard_keys(self, key_name1, key_name2, key_name3):
            try:
                pyautogui.hotkey(key_name1, key_name2, key_name3)
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
        
        def press_keyboard_keypairs(self, key_name1, key_name2):
            try:
                pyautogui.hotkey(key_name1, key_name2)
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
       
        def select_cells(self, count, keyname):
            try:
                for _ in range(int(count)):
                    pyautogui.hotkey('ctrl','shiftright','shiftleft',keyname)
            except Exception as e:
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")

        def input_text_with_offset(self, locator, x_divide, y_divide, text):
            try:
                element = self._sel_lib.get_webelement(locator)
                element_size = element.size
                print(element_size)
                print(float(x_divide))
                print(element_size['width'])
                offset_x = element_size['width']/float(x_divide)
                offset_y = element_size['height']/float(y_divide)
                print(offset_x, offset_y)
                ActionChains(self._driver).move_to_element_with_offset(element, offset_x, offset_y).click().send_keys(text).perform()
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
        
        def double_click_element_with_offset(self, locator, x_divide, y_divide):
            try:
                element = self._sel_lib.get_webelement(locator)
                element_size = element.size
                print(element_size)
                print(float(x_divide))
                print(element_size['width'])
                offset_x = element_size['width']/float(x_divide)
                offset_y = element_size['height']/float(y_divide)
                print(offset_x, offset_y)
                ActionChains(self._driver).move_to_element_with_offset(element, offset_x, offset_y).double_click().perform()
            except Exception as e:
                # If an exception occurs, take a screenshot
                filename = time.strftime("%H%M%S")
                self.screenshot_page(filename)
                raise AssertionError(f"Failed due to: {e}")
        
        def get_pdf_content(self, pdf_path):
            with open(pdf_path, 'rb') as file:
                pdf_reader = PdfReader(file)
                pdf_content = ''
                for page_num in range(len(pdf_reader.pages)):
                    pdf_content += pdf_reader.pages[page_num].extract_text()
            return pdf_content
        
        def get_fullscreen_size(self):
            resolution = pyautogui.size()
            print(resolution)
        
        def get_word_window_size(self):
            word_window = gw.getWindowsWithTitle("Exe-8")
            if word_window:
                return word_window[0].size
            else:
                return None

        def get_chrome_url(self):
            chrome_window = gw.getActiveWindow()
            if chrome_window:
                # Focus on the Chrome window
                chrome_window.activate()
                # Send Ctrl + L (to focus on the address bar)
                pyautogui.hotkey('ctrl', 'l')
                time.sleep(1)  # Add a delay to ensure the address bar is focused
                # Send Ctrl + C (to copy the URL)
                pyautogui.hotkey('ctrl', 'c')
                time.sleep(1)  # Add a delay to ensure the copying is completed
                # Get the URL from the clipboard using pyperclip
                url = pyperclip.paste()
                pyautogui.hotkey('ctrl', 'w')
                return url.strip()  # Trim any leading/trailing spaces
            else:
                print("Chrome window not found.")
                return None

        def open_word_file(self, word_path, excel_file_path, sheet_name):
            try:
                # Call get_data_values to retrieve values from the Excel file
                data_values = self.get_data_values(excel_file_path, sheet_name)

                for key in data_values:
                    # Open the Word file using the file path in ColumnA
                    path = word_path+f'\\{key}'
                    subprocess.Popen(path, shell=True)
                    time.sleep(7)
                    # pyautogui.press('enter')
                    # time.sleep(3)
                    # pyautogui.keyDown('ctrl')
                    # pyautogui.keyDown('s')
                    # pyautogui.keyUp('s')
                    # pyautogui.keyUp('ctrl')
                    # time.sleep(2)
                    # pyautogui.press('e')
                    # time.sleep(2)
                    
                    for key1 in range(len(data_values[key]['ColumnB'])):
                        # To Find the value
                        time.sleep(1)
                        pyautogui.hotkey('ctrl', 'f')
                        time.sleep(2)
                        pyautogui.typewrite(data_values[key]['ColumnB'][key1])
                        pyautogui.press('enter')
                        time.sleep(2)
                        pyautogui.moveTo(1200, 420)
                        time.sleep(2)
                        pyautogui.keyDown('ctrl')
                        pyautogui.click()
                        pyautogui.keyUp('ctrl')
                        time.sleep(1)
                        pyautogui.press('enter')
                        time.sleep(2)
                        actual_url = self.get_chrome_url()
                        
                        if actual_url.lower() == data_values[key]['ColumnC'][key1].lower():
                            print(f"URL verification passed. Doc: {key} Actual URL: {actual_url}")
                        else:
                            print(f"URL verification failed. Doc: {key} Actual URL: {actual_url}, Expected URL: {data_values[key]['ColumnC'][key1]}")
                        
                        pyautogui.hotkey('alt', 'tab')
                        time.sleep(2)
                            
                os.system("taskkill /f /im WINWORD.EXE")
            except Exception as e:
                os.system("taskkill /f /im WINWORD.EXE")

        def get_data_values(self, file_path, sheet_name):
            wb = openpyxl.load_workbook(file_path)
            sheet = wb[sheet_name]

            data_values = {}

            for row in range(2, sheet.max_row + 1):
                # Get values from columns A, B, and C
                data = sheet.cell(row=row, column=1).value
                value_b = sheet.cell(row=row, column=2).value
                value_c = sheet.cell(row=row, column=3).value

                # If the data is not already in the dictionary, add it
                if data not in data_values:
                    data_values[data] = {'ColumnB': [], 'ColumnC': []}

                # Add values for the current data
                data_values[data]['ColumnB'].append(value_b)
                data_values[data]['ColumnC'].append(value_c)

            return data_values

        def select_canvas_checkbox(self, locator):
            element = self._sel_lib.get_webelement(locator)
            time.sleep(1)
            ActionChains(self._driver).click(element).key_down(Keys.CONTROL).send_keys(Keys.ARROW_LEFT).key_up(Keys.CONTROL).perform()
            time.sleep(1)
            ActionChains(self._driver).click(element).key_down(Keys.SPACE).key_up(Keys.SPACE).perform()

        def enter_canvas_description(self, locator, text):
            element = self._sel_lib.get_webelement(locator)
            time.sleep(1)
            ActionChains(self._driver).click(element).key_down(Keys.CONTROL).send_keys(Keys.ARROW_LEFT).key_up(Keys.CONTROL).perform()
            # ActionChains(self._driver).click(element).key_down(Keys.TAB).key_up(Keys.TAB).key_down(Keys.TAB).key_up(Keys.TAB).send_keys(text).perform()
            time.sleep(1)
            ActionChains(self._driver).click(element).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(text).perform()

        def select_reference(self, locator):
            element = self._sel_lib.get_webelement(locator)
            time.sleep(1)
            ActionChains(self._driver).click(element).key_down(Keys.CONTROL).send_keys(Keys.ARROW_LEFT).key_up(Keys.CONTROL).perform()
            # ActionChains(self._driver).click(element).key_down(Keys.TAB).key_up(Keys.TAB).key_down(Keys.TAB).key_up(Keys.TAB).key_down(Keys.TAB).key_up(Keys.TAB).key_down(Keys.SPACE).key_up(Keys.SPACE).perform()
            time.sleep(1)
            ActionChains(self._driver).click(element).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.SPACE).perform()

        def move_to_next_row(self, locator):
            element = self._sel_lib.get_webelement(locator)
            time.sleep(1)
            ActionChains(self._driver).click(element).key_down(Keys.CONTROL).send_keys(Keys.ARROW_LEFT).key_up(Keys.CONTROL).perform()
            ActionChains(self._driver).click(element).send_keys(Keys.ARROW_DOWN).perform()

        def enter_test_step(self, locator, text):
            element = self._sel_lib.get_webelement(locator)
            time.sleep(1)
            ActionChains(self._driver).click(element).key_down(Keys.CONTROL).send_keys(Keys.ARROW_LEFT).key_up(Keys.CONTROL).perform()
            # ActionChains(self._driver).click(element).key_down(Keys.TAB).key_up(Keys.TAB).key_down(Keys.TAB).key_up(Keys.TAB).key_down(Keys.TAB).key_up(Keys.TAB).send_keys(text).perform()
            time.sleep(1)
            ActionChains(self._driver).click(element).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(text).perform()

        def enter_expected_result(self, locator, text):
            element = self._sel_lib.get_webelement(locator)
            time.sleep(1)
            ActionChains(self._driver).click(element).key_down(Keys.CONTROL).send_keys(Keys.ARROW_LEFT).key_up(Keys.CONTROL).perform()
            time.sleep(1)
            ActionChains(self._driver).click(element).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(text).perform()

        def enter_actual_result(self, locator, text):
            element = self._sel_lib.get_webelement(locator)
            time.sleep(1)
            ActionChains(self._driver).click(element).key_down(Keys.CONTROL).send_keys(Keys.ARROW_LEFT).key_up(Keys.CONTROL).perform()
            time.sleep(1)
            ActionChains(self._driver).click(element).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(text).perform()

        def select_test_result(self, locator):
            element = self._sel_lib.get_webelement(locator)
            time.sleep(1)
            ActionChains(self._driver).click(element).key_down(Keys.CONTROL).send_keys(Keys.ARROW_LEFT).key_up(Keys.CONTROL).perform()
            time.sleep(1)
            ActionChains(self._driver).click(element).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.ARROW_RIGHT).send_keys(Keys.SPACE).perform()
        
        def move_to_first_row(self, locator):
            element = self._sel_lib.get_webelement(locator)
            time.sleep(1)
            ActionChains(self._driver).click(element).key_down(Keys.CONTROL).send_keys(Keys.ARROW_LEFT).key_up(Keys.CONTROL).perform()
            ActionChains(self._driver).click(element).key_down(Keys.CONTROL).send_keys(Keys.ARROW_UP).key_up(Keys.CONTROL).perform()
            
        def get_column_values(self, file_path, sheet_name, column_name):
            try:
                # Read the Excel file
                df = pd.read_excel(file_path, sheet_name=sheet_name)

                # Get the values of the specified column as a list
                column_values = df[column_name].tolist()

                return column_values

            except Exception as e:
                print(f"Error: {e}")
                return None
    
        def verify_response(self, project_folder='none', filename='none'):
                url = self._driver.current_url
                response = requests.get(url)
                # filename = time.strftime("%H%M%S")
                # file_name = os.path.join(project_folder, filename)
                # with open(file_name, 'wb') as f:
                #         f.write(response.content)
                if response.status_code == 200:
                    print(f"Success! The response code is {response.status_code}")
                else:
                    print(f"Error! The response code is {response.status_code}")

        def wait_until_progressbar(self, time):
            wait = WebDriverWait(self._driver, time)
            wait.until(lambda driver: driver.execute_script("return document.readyState === 'complete' && jQuery.active === 0 && document.querySelector(\"[id='imgPgrss'][style*='display: none;']\") !== null"))

        def wait_until_progressbar_with_iFrame(self, time_ms):
            self._driver.switch_to.parent_frame()
            wait = WebDriverWait(self._driver, time_ms)
            wait.until(lambda driver: driver.execute_script("return document.readyState === 'complete' && jQuery.active === 0 && document.querySelector(\"[id='imgPgrss'][style*='display: none;']\") !== null"))
            self._driver.switch_to.frame("framecontent")
            time.sleep(1)

        def read_excel_as_table(Self, filepath, sheet_name=None):
            """Reads an Excel file and returns a table-like structure with columns and rows"""
            # Load the workbook and the specified sheet
            excel_data = pd.read_excel(filepath, sheet_name=sheet_name)
           
            # Check if the sheet is empty
            if excel_data.empty:
                raise ValueError(f"The sheet '{sheet_name}' is empty or does not exist.")
            variables_dict = {}
 
            # Loop through each row in the DataFrame and set variables in the dictionary
            for _, row in excel_data.iterrows():
                var_name = row['Variable_Name']
                var_value = row['Value']
                variables_dict[var_name] = var_value
           
            return variables_dict