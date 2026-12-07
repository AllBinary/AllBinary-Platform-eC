/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "File"
import "BufferedWriter"
import "RandomAccessFile"
import "FileWriter"
import "StringMaker"
import "CommonSeps"
import "BufferedReader"
import "FileReader"
import "LogFormatUtil"

public class FileLog : JObject
{
public:
   FileLog jinit_FileLog_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

StringUtil FileLog_stringUtil;
int64 FileLog_logLength = 33000000LL;
JString FileLog_logPath;
JString FileLog_extension;
JString FileLog_fileName;
JString FileLog_backupFileName;
JString FileLog_ORG_ALLBINARY;
bool FileLog_firstTime = true;
File FileLog_logFile;
File FileLog_logFileBak = null;
BufferedWriter FileLog_fileOut = null;
int FileLog_backupIndex = 0;

void FileLog_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileLog_stringUtil = StringUtil_getInstance();
   
   FileLog_logPath = JR_lit("g:\\log\\");
   
   FileLog_extension = JString_copy(JR_lit("dat"));
   
   FileLog_fileName = JString_copy(JR_concat(JR_ofString(JR_lit("log.")), JR_ofString((FileLog_jclinit(), FileLog_extension))));
   
   FileLog_backupFileName = (FileLog_jclinit(), FileLog_fileName).concat(JR_lit(".bak"));
   
   FileLog_ORG_ALLBINARY = JR_lit("org.allbinary: ");
   
   FileLog_logFile = (File { }).jinit_File_2((FileLog_jclinit(), FileLog_logPath), (FileLog_jclinit(), FileLog_fileName));
}

// synchronized
bool FileLog_createLogFile()
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            bool canWrite;
            FileLog_logFile = (File { }).jinit_File_2((FileLog_jclinit(), FileLog_logPath), (FileLog_jclinit(), FileLog_fileName));
            if (!FileLog_firstTime) {
                FileLog_fileOut = (BufferedWriter { }).jinit_BufferedWriter_1((FileWriter { }).jinit_FileWriter_1((FileLog_jclinit(), FileLog_logFile)));
            } else {
                RandomAccessFile raFile;
                FileLog_firstTime = false;
                raFile = (RandomAccessFile { }).jinit_RandomAccessFile_2((FileLog_jclinit(), FileLog_logFile), JR_lit("rw"));
                raFile.seek(raFile.length());
                FileLog_fileOut = (BufferedWriter { }).jinit_BufferedWriter_1((FileWriter { }).jinit_FileWriter_1(raFile.getFD()));
            }
            canWrite = (FileLog_jclinit(), FileLog_logFile).canWrite();
            { bool jreturnValue = canWrite; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_lit("Error Creating Log: ")), JR_ofObject(e))));
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

// synchronized
bool FileLog_createLogFileBackup()
{
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      CommonSeps jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      CommonSeps jtemp8;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringMaker;
            JString line;
            BufferedWriter tmpOut;
            BufferedReader tmpIn;
            stringMaker = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = CommonSeps_getInstance();
            jtemp3 = stringMaker.append((FileLog_jclinit(), FileLog_backupFileName));
            jtemp2 = jtemp3.append(jtemp4.PERIOD);
            jtemp1 = jtemp2.appendint(FileLog_backupIndex);
            FileLog_logFileBak = (File { }).jinit_File_2((FileLog_jclinit(), FileLog_logPath), jtemp1.toString());
            while (FileLog_logFileBak.isFile()) {
                FileLog_backupIndex++;
                stringMaker.delete_(0, stringMaker.length());
                jtemp8 = CommonSeps_getInstance();
                jtemp7 = stringMaker.append((FileLog_jclinit(), FileLog_backupFileName));
                jtemp6 = jtemp7.append(jtemp8.PERIOD);
                jtemp5 = jtemp6.appendint(FileLog_backupIndex);
                FileLog_logFileBak = (File { }).jinit_File_2((FileLog_jclinit(), FileLog_logPath), jtemp5.toString());
            }
            line = JR_lit("");
            tmpOut = (BufferedWriter { }).jinit_BufferedWriter_1((FileWriter { }).jinit_FileWriter_1(FileLog_logFileBak));
            tmpIn = (BufferedReader { }).jinit_BufferedReader_1((FileReader { }).jinit_FileReader_1((FileLog_jclinit(), FileLog_logFile)));
            while (tmpIn.ready()) {
                line = tmpIn.readLine();
                tmpOut.write_3_Stringintint(line, 0, line.length());
                tmpOut.newLine();
            }
            tmpOut.flush();
            tmpOut.close();
            tmpIn.close();
            (FileLog_jclinit(), FileLog_logFile).delete_();
            { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_lit("Error Creating Backup: ")), JR_ofObject(e))));
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
}

// synchronized
JString FileLog_put_3_StringObjectString(JString specialMessage, JObject anyType, JString functionName)
{
        return FileLog_put_4_StringObjectStringThrowable(specialMessage, anyType, functionName, null);
}

// synchronized
JString FileLog_put_4_StringObjectStringThrowable(JString specialMessage, JObject anyType, JString functionName, Throwable exception)
{
      LogFormatUtil jtemp11;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            int64 length;
            JString className;
            JString message;
            if (FileLog_firstTime == true) {
                FileLog_createLogFileBackup();
                if (FileLog_createLogFile() == false) {
                    { JString jreturnValue = JString_copy(JR_lit("Log File Creation Error")); JR_pop(&jtry3); return jreturnValue; }
                }
            }
            length = ((int64) (FileLog_jclinit(), FileLog_logFile).length());
            if (length > FileLog_logLength) {
                if (!(FileLog_createLogFileBackup()) || FileLog_createLogFile() == false) {
                    { JString jreturnValue = JString_copy(JR_lit("Couldn't Create a Backup file")); JR_pop(&jtry3); return jreturnValue; }
                }
            }
            className = JString_copy((FileLog_jclinit(), FileLog_stringUtil).NULL_STRING);
            if (functionName == null) {
                functionName = JString_copy((FileLog_jclinit(), FileLog_stringUtil).NULL_STRING);
            }
            if (specialMessage == null) {
                specialMessage = JString_copy((FileLog_jclinit(), FileLog_stringUtil).NULL_STRING);
            }
            
            if (JR_getClass(anyType).getName() != null) {
                
            className = JString_copy(JR_getClass(anyType).getName());
            }
            jtemp11 = LogFormatUtil_getInstance();
            message = jtemp11.get_(className, functionName, specialMessage, exception);
            FileLog_fileOut.write(message, 0, message.length());
            FileLog_fileOut.newLine();
            FileLog_fileOut.flush();
            { JString jreturnValue = JString_copy(JR_concat(JR_ofString((FileLog_jclinit(), FileLog_ORG_ALLBINARY)), JR_ofString(message))); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            return JString_copy(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofObject(e)));
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
}

// synchronized
JString FileLog_put_3_StringStringString(JString specialMessage, JString className, JString functionName)
{
        return FileLog_put_4_StringStringStringException(specialMessage, className, functionName, null);
}

// synchronized
JString FileLog_put_4_StringStringStringException(JString specialMessage, JString className, JString functionName, Exception exception)
{
      LogFormatUtil jtemp12;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            int64 length;
            JString message;
            if (FileLog_firstTime == true) {
                FileLog_createLogFileBackup();
                if (FileLog_createLogFile() == false) {
                    { JString jreturnValue = JString_copy(JR_lit("Log File Creation Error")); JR_pop(&jtry4); return jreturnValue; }
                }
            }
            length = ((int64) (FileLog_jclinit(), FileLog_logFile).length());
            if (length > FileLog_logLength) {
                if (!(FileLog_createLogFileBackup()) || FileLog_createLogFile() == false) {
                    { JString jreturnValue = JString_copy(JR_lit("Couldn't Create a Backup file")); JR_pop(&jtry4); return jreturnValue; }
                }
            }
            if (functionName == null) {
                functionName = JString_copy((FileLog_jclinit(), FileLog_stringUtil).NULL_STRING);
            }
            if (specialMessage == null) {
                specialMessage = JString_copy((FileLog_jclinit(), FileLog_stringUtil).NULL_STRING);
            }
            jtemp12 = LogFormatUtil_getInstance();
            message = jtemp12.get_(className, functionName, specialMessage, exception);
            FileLog_fileOut.write(message, 0, message.length());
            FileLog_fileOut.newLine();
            FileLog_fileOut.flush();
            { JString jreturnValue = JString_copy(JR_concat(JR_ofString((FileLog_jclinit(), FileLog_ORG_ALLBINARY)), JR_ofString(message))); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            return JString_copy(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofObject(e)));
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
}

JString FileLog_getFilePath()
{
        return JR_concat(JR_ofString((FileLog_jclinit(), FileLog_logPath)), JR_ofString((FileLog_jclinit(), FileLog_fileName)));
}


