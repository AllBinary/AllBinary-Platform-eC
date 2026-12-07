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
// package org.allbinary.logic.communication.sql
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "StringUtil"
import "CommonStrings"
import "CommonSeps"
import "SqlStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbPath"
import "AbFile"
import "AbFileOutputStream"
import "OutputStream"
import "Calendar"
import "StringMaker"
import "AbPathData"
import "Directory"
import "FileUtil"
import "URLGLOBALS"
import "PATH_GLOBALS"
import "ResultSet"
import "ResultSetMetaData"
import "StreamUtil"
import "AbSqlTable"
import "BufferedLineReader"
import "Portion"

public class AbSqlTableUtil : JObject
{
public:
   LogUtil logUtil;
   JString EXTENSION;
   JString END;
   JString SAVING_BACKUP_PATH;
   JString FILE_LABEL;
   JString METHOD_RESTORE_TABLE;
   JString METHOD_BACKUP_TABLE;
   JString METHOD_BACKUP_FILE;
   JString METHOD_GET_OUTPUT_STREAM;
   JString TABLE_CREATION_SUCCESS;
   JString DROPPED_SUCCESS;
   JString SAVING;
   JString APPENDING;
   JString TABLE_LABEL;
   JString BACKUP_SUCCESS;
   JString ERROR_CREATING;
   JString TOTAL_LABEL;
   JString SECTION_LABEL;
   JString DASH;
   JString PORTION_RESTORED;
   uint16 * specialCharArray;
   JString NEW_LINE;
   StringUtil stringUtil;
   CommonStrings commonStrings;
   CommonSeps commonSeps;
   SqlStrings sqlStrings;

   void jfields_AbSqlTableUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.EXTENSION = JR_lit(".adb");
    this.END = JR_lit("')\n");
    this.SAVING_BACKUP_PATH = JR_lit("Saving Backup: Path: ");
    this.FILE_LABEL = JR_lit(" File: ");
    this.METHOD_RESTORE_TABLE = JR_lit("restoreTable()");
    this.METHOD_BACKUP_TABLE = JR_lit("backupTable()");
    this.METHOD_BACKUP_FILE = JR_lit("backupFile()");
    this.METHOD_GET_OUTPUT_STREAM = JR_lit("getOutputStream()");
    this.TABLE_CREATION_SUCCESS = JR_lit("Table Creation Successful: ");
    this.DROPPED_SUCCESS = JR_lit(" Dropped Successfully");
    this.SAVING = JR_lit("Saving: ");
    this.APPENDING = JR_lit("Appending: ");
    this.TABLE_LABEL = JR_lit("Table: ");
    this.BACKUP_SUCCESS = JR_lit(" Backup Success");
    this.ERROR_CREATING = JR_lit("Error Creating: ");
    this.TOTAL_LABEL = JR_lit(" Total: ");
    this.SECTION_LABEL = JR_lit(" Section: ");
    this.DASH = JR_lit(" - ");
    this.PORTION_RESTORED = JR_lit(" Portion Restored");
    this.specialCharArray = ((uint16 *) JR_arrayOfInt(sizeof(uint16), 3, ((uint16) '\n'), ((uint16) '\f'), ((uint16) '\r')));
    this.NEW_LINE = JR_lit("\\n");
    this.stringUtil = StringUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.sqlStrings = SqlStrings_getInstance();
   }

   AbSqlTableUtil jinit_AbSqlTableUtil_0()
   {
      jinit_JObject_0();
      jfields_AbSqlTableUtil();
      return this;
   }
   OutputStream getOutputStream(JString backupPath, JString tableName)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString fileName;
            AbPath backupFilePath;
            AbFile backupFile;
            OutputStream outputStream;
            fileName = JR_concat(JR_ofString(tableName), JR_ofString(this.EXTENSION));
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(this.SAVING), JR_ofString(tableName)), this, this.METHOD_GET_OUTPUT_STREAM);
            }
            backupFilePath = (AbPath { }).jinit_AbPath_2(backupPath, fileName);
            backupFile = AbFile_createAbFile(backupFilePath);
            if (backupFile.exists()) {
                this.backupFile(backupFilePath, backupPath, tableName);
                backupFile.delete_();
            }
            backupFile.createNewFile();
            outputStream = (AbFileOutputStream { }).jinit_AbFileOutputStream_1(backupFile);
            { OutputStream jreturnValue = outputStream; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_lit("Create File"), this, this.METHOD_GET_OUTPUT_STREAM, e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   bool backupFile(AbPath path, JString backupPath, JString tableName)
   {
      AbPathData jtemp3;
      LogConfigTypeFactory jtemp4;
      FileUtil jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Calendar calendar;
            Long timeLong;
            JString time;
            StringMaker stringBuffer;
            JString fileName;
            AbPath backupAbPath;
            AbFile backupFileBak;
            calendar = Calendar_getInstance();
            timeLong = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = timeLong.toString();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            fileName = JR_concat(JR_ofString(tableName), JR_ofString(this.EXTENSION));
            stringBuffer.append(backupPath);
            jtemp3 = AbPathData_getInstance();
            stringBuffer.append(jtemp3.SEPARATOR);
            stringBuffer.append(time);
            backupAbPath = (AbPath { }).jinit_AbPath_1(stringBuffer.toString());
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLLOGGING)) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(this.SAVING_BACKUP_PATH);
                stringBuffer.append(backupAbPath.toFileSystemString());
                stringBuffer.append(this.FILE_LABEL);
                stringBuffer.append(fileName);
                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_BACKUP_FILE);
            }
            Directory_create_1_AbPath(backupAbPath);
            backupFileBak = AbFile_createAbFile(backupAbPath.toFileSystemString());
            backupFileBak.createNewFile();
            jtemp5 = FileUtil_getInstance();
            jtemp5.copy_2_AbPathAbPath(path, backupAbPath);
            { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_BACKUP_FILE, e);
            }
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   JString convertNewLines(JString value)
   {
        StringMaker stringBuffer;
        int index;
        int lastIndex;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        index = 0;
        lastIndex = 0;
        while (index < value.length()) {
            index = value.indexOfChar_2(this.specialCharArray[0], lastIndex);
            if (index != -1) {
                JString nextLine;
                nextLine = value.substring_2(lastIndex, index - 1);
                stringBuffer.append(nextLine);
                stringBuffer.append(this.NEW_LINE);
                lastIndex = index + 1;
            } else {
                break;
            }
        }
        if (lastIndex < value.length()) {
            stringBuffer.append(value.substring_2(lastIndex, value.length()));
        }
        return stringBuffer.toString();
   }
   virtual JString backupTable(AbSqlTable abSqlTable)
   {
      PATH_GLOBALS jtemp7;
      LogConfigTypeFactory jtemp8;
      StringBuilder jtemp12;
      LogConfigTypeFactory jtemp13;
      StreamUtil jtemp14;
      LogConfigTypeFactory jtemp15;
        JString tableName;
        tableName = abSqlTable.getTableName();
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            int count;
            JString sqlStatement;
            JString path;
            ResultSet rset;
            ResultSetMetaData rsmd;
            int colNum;
            JString QUERY_START;
            StringMaker stringBuffer;
            OutputStream outputStream;
            count = 0;
            sqlStatement = JR_concat(JR_ofString(this.sqlStrings.SELECT_ALL_FROM), JR_ofString(tableName));
            jtemp7 = PATH_GLOBALS_getInstance();
            path = JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp7.BACKUP_PATH));
            if (!Directory_create_1_AbPath((AbPath { }).jinit_AbPath_1(path))) {
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGING)) {
                    this.logUtil.putF(JR_concat(JR_ofString(this.ERROR_CREATING), JR_ofString(path)), this, this.METHOD_BACKUP_TABLE);
                }
            }
            rset = abSqlTable.executeSQLStatement(sqlStatement);
            rsmd = rset.getMetaData();
            colNum = rsmd.getColumnCount();
            jtemp12 = (StringBuilder { }).jinit_StringBuilder_0();
            
            
            
            QUERY_START = jtemp12.append(this.sqlStrings.INSERT_INTO).append(tableName).append(this.sqlStrings.VALUES).toString();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            outputStream = this.getOutputStream(path, tableName);
            while (rset.next()) {
                JString sqlStatementLine;
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(QUERY_START);
                { int i; for (i = 1; i < colNum; i++) {
                    JString value;
                    value = rset.getString(i);
                    stringBuffer.append(this.convertNewLines(value));
                    stringBuffer.append(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP);
                } }
                stringBuffer.append(rset.getString(colNum));
                stringBuffer.append(this.END);
                sqlStatementLine = stringBuffer.toString();
                jtemp13 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLLOGGING)) {
                    this.logUtil.putF(JR_concat(JR_ofString(this.APPENDING), JR_ofString(sqlStatementLine)), this, this.METHOD_BACKUP_TABLE);
                }
                outputStream.writeBytes(sqlStatementLine.getBytes(), 0, JR_len(sqlStatementLine.getBytes()));
            }
            jtemp14 = StreamUtil_getInstance();
            jtemp14.close(outputStream);
            { JString jreturnValue = JR_concat(JR_ofString(JR_concat(JR_ofString(this.TABLE_LABEL), JR_ofString(tableName))), JR_ofString(this.BACKUP_SUCCESS)); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_lit("Backup Table Failed\nSQL Statement"), this, this.METHOD_BACKUP_TABLE, e);
            }
            return JR_concat(JR_ofString(JR_concat(JR_ofString(this.TABLE_LABEL), JR_ofString(tableName))), JR_ofString(JR_lit(" Backup Failed")));
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString restoreTable(AbSqlTable abSqlTable, Portion portion)
   {
      PATH_GLOBALS jtemp16;
      Integer jtemp17;
      LogConfigTypeFactory jtemp18;
      Integer jtemp19;
      LogConfigTypeFactory jtemp20;
      LogConfigTypeFactory jtemp21;
        JString tableName;
        tableName = abSqlTable.getTableName();
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JString path;
            int current;
            AbFile backupFile;
            BufferedLineReader bufferedLineReader;
            int64 size;
            int64 section;
            int64 start;
            int64 end;
            StringMaker stringBuffer;
            JString line;
            jtemp16 = PATH_GLOBALS_getInstance();
            path = JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp16.BACKUP_PATH));
            jtemp17 = portion.getCurrent();
            current = jtemp17.intValue();
            if (current == 0) {
                if (Directory_create_1_AbPath((AbPath { }).jinit_AbPath_1(path))) {
                    jtemp18 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLLOGGING)) {
                        this.logUtil.putF(JR_concat(JR_ofString(this.ERROR_CREATING), JR_ofString(path)), this, this.METHOD_RESTORE_TABLE);
                    }
                }
            }
            backupFile = AbFile_createAbFile(path, JR_concat(JR_ofString(tableName), JR_ofString(this.EXTENSION)));
            bufferedLineReader = (BufferedLineReader { }).jinit_BufferedLineReader_1(backupFile);
            size = bufferedLineReader.getSize();
            jtemp19 = portion.getTotal();
            section = size / jtemp19.intValue() + 1;
            start = section * ((int64) current);
            end = start + section;
            if (end > size) {
                end = size;
            }
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.TOTAL_LABEL);
            stringBuffer.append(size);
            stringBuffer.append(this.SECTION_LABEL);
            stringBuffer.append(start);
            stringBuffer.append(this.DASH);
            stringBuffer.append(end);
            jtemp20 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp20.SQLLOGGING)) {
                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_RESTORE_TABLE);
            }
            bufferedLineReader.readUpToLines(start);
            line = this.stringUtil.EMPTY_STRING;
            while (((int64) bufferedLineReader.getCurrent()) < end && bufferedLineReader.ready()) {
                line = bufferedLineReader.readLine();
                if (line.length() > 1) {
                    abSqlTable.executeSQLStatement(line);
                }
            }
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.append(this.TABLE_LABEL);
            stringBuffer.append(tableName);
            stringBuffer.append(this.PORTION_RESTORED);
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            StringMaker stringBuffer;
            jtemp21 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.SQLLOGGINGERROR)) {
                this.logUtil.put(JR_lit("Restore Table Failed\nSQL Statement"), this, this.METHOD_RESTORE_TABLE, e);
            }
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.TABLE_LABEL);
            stringBuffer.append(tableName);
            stringBuffer.append(JR_lit(" Restoration Failed"));
            return stringBuffer.toString();
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};

AbSqlTableUtil AbSqlTableUtil_instance;

void AbSqlTableUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbSqlTableUtil_instance = (AbSqlTableUtil { }).jinit_AbSqlTableUtil_0();
}

AbSqlTableUtil AbSqlTableUtil_getInstance()
{
        return (AbSqlTableUtil_jclinit(), AbSqlTableUtil_instance);
}


