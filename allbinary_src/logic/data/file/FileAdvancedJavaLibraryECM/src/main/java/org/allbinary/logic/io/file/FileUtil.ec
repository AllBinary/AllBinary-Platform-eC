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
// package org.allbinary.logic.io.file
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "Directory"
import "LogConfigTypeFactory"
import "CommonStrings"
import "StreamUtil"
import "DataOutputStreamFactory"
import "AbDataOutputStream"
import "InputStream"
import "AbFile"
import "AbFileInputStream"
import "AbPath"
import "StringUtil"
import "LogConfigTypes"
import "StringMaker"
import "AbFileLocalInputStream"
import "CommonLabels"
import "FilePathData"
import "AbIOSystem"
import "AbPathData"
import "BasicArrayList"
import "URLGLOBALS"
import "FileWrapperUtil"
import "File"
import "PreLogUtil"
import "FileStreamFactory"
import "OutputStream"
import "FileUtil2"

//data/init/views/TestStore/template/type/genericTemplateObjectConfig.xml
public class FileUtil : JObject
{
public:
   LogUtil logUtil;
   Directory directory;
   LogConfigTypeFactory logConfigTypeFactory;
   CommonStrings commonStrings;
   StreamUtil streamUtil;
   JString WRITE_LABEL;
   JString DATA_LABEL;
   JString WRITE_METHOD;

   void jfields_FileUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.directory = Directory_getInstance();
    this.logConfigTypeFactory = LogConfigTypeFactory_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.streamUtil = StreamUtil_getInstance();
    this.WRITE_LABEL = JR_lit("Write file: ");
    this.DATA_LABEL = JR_lit(" data: ");
    this.WRITE_METHOD = JR_lit("write");
   }
   FileUtil jinit_FileUtil_0()
   {
      jinit_JObject_0();
      jfields_FileUtil();
      {
      }
      return this;
   }
   virtual void write_2_InputStreamAbFile(InputStream inputStream, AbFile file)
   {
      DataOutputStreamFactory jtemp1;
        AbDataOutputStream dataOutputStream;
        jtemp1 = DataOutputStreamFactory_getInstance();
        dataOutputStream = jtemp1.getInstanceForAbFile(file);
        this.write_2_InputStreamAbDataOutputStream(inputStream, dataOutputStream);
   }
   virtual void write_2_InputStreamAbDataOutputStream(InputStream inputStream, AbDataOutputStream dataOutputStream)
   {
      StreamUtil jtemp2;
      StreamUtil jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp3 = StreamUtil_getInstance();
            dataOutputStream = ((AbDataOutputStream)(jtemp3.get_(inputStream, dataOutputStream, (void *)(((char *) JR_newArray(sizeof(char), 16384))))));
            dataOutputStream.flush();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            jrethrow1 = jcaught1;
            }
            jtemp2 = StreamUtil_getInstance();
            jtemp2.close(dataOutputStream);
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void write_3(InputStream inputStream, AbDataOutputStream dataOutputStream, char * buffer)
   {
      StreamUtil jtemp4;
      StreamUtil jtemp5;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp5 = StreamUtil_getInstance();
            dataOutputStream = ((AbDataOutputStream)(jtemp5.get_(inputStream, dataOutputStream, (void *)(buffer))));
            dataOutputStream.flush();
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            jrethrow2 = jcaught2;
            }
            jtemp4 = StreamUtil_getInstance();
            jtemp4.close(dataOutputStream);
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void copy_2_AbFileInputStreamAbDataOutputStream(AbFileInputStream dataInputStream, AbDataOutputStream dataOutputStream)
   {
      StreamUtil jtemp6;
      StreamUtil jtemp7;
      StreamUtil jtemp8;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            jtemp8 = StreamUtil_getInstance();
            dataOutputStream = ((AbDataOutputStream)(jtemp8.get_(dataInputStream, dataOutputStream, (void *)(((char *) JR_newArray(sizeof(char), 16384))))));
            dataOutputStream.flush();
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            jrethrow3 = jcaught3;
            }
            jtemp6 = StreamUtil_getInstance();
            jtemp6.close(dataOutputStream);
            jtemp7 = StreamUtil_getInstance();
            jtemp7.close(dataInputStream);
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   AbPath fixPath(AbFile file, AbPath path, AbPath realPath, JString cloud)
   {
      JString jtemp9;
      JString jtemp10;
      JString jtemp11;
      StringUtil jtemp12;
        int beginIndex;
        int endIndex;
        JString fixedPathString;
        AbPath fixedPath;
        JString string;
        AbPath outPath;
        jtemp9 = file.getPath();
        beginIndex = jtemp9.indexOf_1(cloud) + cloud.length();
        jtemp10 = file.getPath();
        endIndex = jtemp10.indexOf_1(file.getName());
        jtemp11 = file.getPath();
        fixedPathString = JR_concat(JR_ofString(realPath.toFileSystemString()), JR_ofString(jtemp11.substring_2(beginIndex, endIndex)));
        jtemp12 = StringUtil_getInstance();
        fixedPath = (AbPath { }).jinit_AbPath_2(fixedPathString, jtemp12.EMPTY_STRING);
        this.directory.create_1_AbPath(fixedPath);
        string = fixedPath.toFileSystemString();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
            this.logUtil.putF(string, this, JR_lit("fixPath"));
        }
        outPath = (AbPath { }).jinit_AbPath_2(string, file.getName());
        return outPath;
   }
   virtual void copyToCloud_4_AbFileAbPathAbPathString(AbFile file, AbPath path, AbPath realPath, JString cloud)
   {
        this.copyToCloud_6(file, path, realPath, cloud, false, false);
   }
   virtual void copyToCloud_6(AbFile file, AbPath path, AbPath realPath, JString cloud, bool overwriteNewer, bool overwriteAll)
   {
      DataOutputStreamFactory jtemp13;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            AbPath outPath;
            AbFile outFile;
            AbDataOutputStream dataOutputStream;
            AbFileInputStream fileInputStream;
            outPath = this.fixPath(file, path, realPath, cloud);
            outFile = AbFile_createAbFileFromAbPath(outPath);
            if (!this.copyPrepare(file, outFile, overwriteNewer, overwriteAll)) {
                JR_pop(&jtry4); return;
            } else {
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("Out File: "));
                    stringBuffer.append(outFile.getPath());
                    stringBuffer.append(JR_lit(" In File: "));
                    stringBuffer.append(file.getPath());
                    stringBuffer.append(JR_lit(" to cloud."));
                    this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyToCloud"));
                }
            }
            jtemp13 = DataOutputStreamFactory_getInstance();
            dataOutputStream = jtemp13.getInstanceForAbFile(outFile);
            fileInputStream = (AbFileLocalInputStream { }).jinit_AbFileLocalInputStream_1(file);
            this.copy_2_AbFileInputStreamAbDataOutputStream(fileInputStream, dataOutputStream);
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILEERROR)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Error Copying File File: "));
                stringBuffer.append(file.toString());
                stringBuffer.append(JR_lit(" to cloud."));
                this.logUtil.put(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyToCloud"), e);
            }
            JR_throw(e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void copyToCloud_2(AbFile file, AbFile outFile)
   {
        this.copyToCloud_4_AbFileAbFilebooleanboolean(file, outFile, false, false);
   }
   virtual void copyToCloud_4_AbFileAbFilebooleanboolean(AbFile file, AbFile outFile, bool overwriteNewer, bool overwriteAll)
   {
      DataOutputStreamFactory jtemp14;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            StringMaker stringBuffer;
            AbDataOutputStream dataOutputStream;
            AbFileInputStream fileInputStream;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            if (!this.copyPrepare(file, outFile, overwriteNewer, overwriteAll)) {
                JR_pop(&jtry5); return;
            } else {
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append(JR_lit("Out File: "));
                    stringBuffer.append(outFile.getPath());
                    stringBuffer.append(JR_lit(" In File: "));
                    stringBuffer.append(file.getPath());
                    stringBuffer.append(JR_lit(" to cloud."));
                    this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyToCloud"));
                }
            }
            jtemp14 = DataOutputStreamFactory_getInstance();
            dataOutputStream = jtemp14.getInstanceForAbFile(outFile);
            fileInputStream = (AbFileLocalInputStream { }).jinit_AbFileLocalInputStream_1(file);
            this.copy_2_AbFileInputStreamAbDataOutputStream(fileInputStream, dataOutputStream);
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILEERROR)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Error Copying File File: "));
                stringBuffer.append(file.toString());
                stringBuffer.append(JR_lit(" to cloud."));
                this.logUtil.put(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyToCloud"), e);
            }
            JR_throw(e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   bool copyPrepare(AbFile fromFile, AbFile toFile, bool overwriteNewer, bool overwriteAll)
   {
      CommonLabels jtemp15;
        if (toFile.exists()) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            if (overwriteAll) {
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append(JR_lit("Overwriting File: "));
                    stringBuffer.append(toFile.getPath());
                    this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyFile"));
                }
                toFile.delete_();
                toFile.createNewFile();
            } else if (toFile.lastModified() < fromFile.lastModified() && overwriteNewer) {
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append(JR_lit("Newer by: "));
                    stringBuffer.appendlong(fromFile.lastModified() - toFile.lastModified());
                    stringBuffer.append(JR_lit("ms "));
                    stringBuffer.append(JR_lit("Copying File: "));
                    stringBuffer.append(toFile.getPath());
                    this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyFile"));
                }
                toFile.delete_();
                toFile.createNewFile();
            } else {
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append(JR_lit("File Already Exists"));
                    if (overwriteNewer) {
                        stringBuffer.append(JR_lit(" And Is Not Older"));
                    } else {
                        stringBuffer.append(JR_lit(" And Not A In Overwrite Mode"));
                    }
                    jtemp15 = CommonLabels_getInstance();
                    stringBuffer.append(jtemp15.COLON_SEP);
                    stringBuffer.append(toFile.getPath());
                    this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyFile"));
                }
                return false;
            }
        } else {
            toFile.createNewFile();
        }
        return true;
   }
   void copyFile_2(AbFile fromFile, AbFile toFile)
   {
        this.copyFile_4(fromFile, toFile, false, false);
   }
   void copyFile_4(AbFile fromFile, AbFile toFile, bool overwriteNewer, bool overwriteAll)
   {
      DataOutputStreamFactory jtemp16;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            AbDataOutputStream dataOutputStream;
            AbFileInputStream fileInputStream;
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Copying "));
                stringBuffer.appendlong(((int64) fromFile.length()));
                stringBuffer.append(JR_lit(" bytes from File: "));
                stringBuffer.append(fromFile.getPath());
                stringBuffer.append(JR_lit(" to: "));
                stringBuffer.append(toFile.getPath());
                this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyFile"));
            }
            if (!this.copyPrepare(fromFile, toFile, overwriteNewer, overwriteAll)) {
                JR_pop(&jtry6); return;
            }
            jtemp16 = DataOutputStreamFactory_getInstance();
            dataOutputStream = jtemp16.getInstanceForAbFile(toFile);
            fileInputStream = AbFileInputStream_createFromAbFile(fromFile);
            this.copy_2_AbFileInputStreamAbDataOutputStream(fileInputStream, dataOutputStream);
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILEERROR)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Error Copying File fromFile: "));
                stringBuffer.append(fromFile.toString());
                stringBuffer.append(JR_lit(" to: "));
                stringBuffer.append(toFile.toString());
                this.logUtil.put(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyFile"), e);
            }
            JR_throw(e);
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual void copyDirectoryPortion(AbPath fromDirectoryAbPath, AbPath toDirectoryAbPath, bool overwriteNewer, bool overwriteAll, int current, int total)
   {
      AbPath jtemp20;
      StringUtil jtemp21;
      JString jtemp22;
      JString jtemp23;
      AbPath jtemp24;
      StringUtil jtemp25;
      StringUtil jtemp26;
        AbFile file;
        BasicArrayList fileList;
        int size;
        StringMaker stringBuffer;
        int portion;
        int start;
        int end;
        AbFile nextFile;
        file = AbFile_createAbFileFromAbPath(fromDirectoryAbPath);
        if (!file.isDirectory()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Not a directory: ")), JR_ofObject(file.getPath()))));
        }
        fileList = this.directory.search_2_AbFileboolean(file, true);
        size = fileList.size();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Searched: "));
        stringBuffer.append(file.getPath());
        stringBuffer.append(JR_lit(" Total: "));
        stringBuffer.appendint(size);
        portion = size / total + 1;
        start = portion * current;
        end = start + portion;
        if (end > size) {
            end = size;
        }
        stringBuffer.append(JR_lit(" Section: "));
        stringBuffer.appendint(start);
        stringBuffer.append(JR_lit(" - "));
        stringBuffer.appendint(end);
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
            this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copySomeFilesToDirectory()"));
        }
        nextFile = null;
        { int index; for (index = start; index < end; index++) {
            nextFile = ((AbFile)(fileList.get_(index)));
            if (nextFile.isDirectory()) {
            } else {
                JString path;
                int beginIndex;
                JString newPath;
                AbFile toFile;
                jtemp21 = StringUtil_getInstance();
                jtemp20 = (AbPath { }).jinit_AbPath_2(nextFile.getPath(), jtemp21.EMPTY_STRING);
                path = jtemp20.getPath();
                jtemp22 = fromDirectoryAbPath.getPath();
                beginIndex = jtemp22.length();
                if (path.indexOf_1(URLGLOBALS_getWebappPath()) < 0) {
                    jtemp25 = StringUtil_getInstance();
                    jtemp24 = (AbPath { }).jinit_AbPath_2(URLGLOBALS_getWebappPath(), jtemp25.EMPTY_STRING);
                    jtemp23 = jtemp24.getPath();
                    beginIndex -= jtemp23.length();
                }
                newPath = JR_concat(JR_ofString(toDirectoryAbPath.toFileSystemString()), JR_ofString(path.substring_1(beginIndex)));
                jtemp26 = StringUtil_getInstance();
                toFile = AbFile_createAbFileFromAbPath((AbPath { }).jinit_AbPath_2(newPath, jtemp26.EMPTY_STRING));
                this.copyFile_4(nextFile, toFile, overwriteNewer, overwriteAll);
            }
        } }
   }
   void copyDirectory(AbFile fromFile, AbFile to)
   {
      AbPathData jtemp27;
      StringUtil jtemp28;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            JString newDirectory;
            AbPath newDirectoryAbPath;
            AbFile * fileArray;
            int size;
            AbFile file;
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Copying Directory from: "));
                stringBuffer.append(fromFile.getPath());
                stringBuffer.append(JR_lit(" to: "));
                stringBuffer.append(to.getPath());
                this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyDirectory"));
            }
            newDirectory = FileUtil_getNewDirectory(fromFile);
            jtemp27 = AbPathData_getInstance();
            jtemp28 = StringUtil_getInstance();
            newDirectoryAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(JR_concat(JR_ofObject(to.getPath()), JR_ofString(jtemp27.SEPARATOR))), JR_ofString(newDirectory)), jtemp28.EMPTY_STRING);
            if (!this.directory.create_1_AbPath(newDirectoryAbPath)) {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Failed to create directory: ")), JR_ofObject(newDirectoryAbPath))));
            }
            fileArray = FileWrapperUtil_wrapFiles((void *)(fromFile.listFiles()));
            size = JR_len(fileArray);
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Copying "));
                stringBuffer.appendint(size);
                stringBuffer.append(JR_lit(" files from: "));
                stringBuffer.append(fromFile.getPath());
                stringBuffer.append(JR_lit(" to: "));
                stringBuffer.append(to.getPath());
                this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyDirectory"));
            }
            file = null;
            { int index; for (index = 0; index < size; index++) {
                file = fileArray[index];
                if (file.isFile()) {
                    this.copyFile_2(file, AbFile_createAbFilePathAndName(newDirectoryAbPath.toString(), file.getName()));
                } else if (file.isDirectory()) {
                    this.copyDirectory(file, AbFile_createAbFileFromAbPath(newDirectoryAbPath));
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("File Copy Error")));
                }
            } }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILEERROR)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Error Copying Directory fromFile: "));
                stringBuffer.append(fromFile.toString());
                stringBuffer.append(JR_lit(" to: "));
                stringBuffer.append(to.toString());
                this.logUtil.put(stringBuffer.toString(), FileUtil_getInstance(), JR_lit("copyDirectory"), e);
            }
            JR_throw(e);
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual bool copy_2_AbPathAbPath(AbPath fromAbPath, AbPath to)
   {
      JString jtemp29;
      JString jtemp30;
        JString COPY;
        COPY = JR_lit("copy");
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            AbFile fromLocationFile;
            AbFile toLocationFile;
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Copying AbPaths from: "));
                stringBuffer.append(fromAbPath.toString());
                stringBuffer.append(JR_lit(" to: "));
                stringBuffer.append(to.toString());
                this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), COPY);
            }
            if (fromAbPath == null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Cannot Copy From A Null Location")));
            }
            if (to == null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Cannot Copy To A Null Location")));
            }
            fromLocationFile = AbFile_createAbFileFromAbPath(fromAbPath);
            toLocationFile = AbFile_createAbFileFromAbPath(to);
            if (fromLocationFile.isFile()) {
                if (toLocationFile.isDirectory()) {
                    AbFile file;
                    file = AbFile_createAbFileWithChild(toLocationFile, fromLocationFile.getName());
                    this.copyFile_2(fromLocationFile, file);
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                        StringMaker stringBuffer;
                        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                        stringBuffer.append(JR_lit("Copied file="));
                        stringBuffer.append(fromLocationFile.getName());
                        stringBuffer.append(JR_lit(" from: "));
                        stringBuffer.append(fromLocationFile.getPath());
                        stringBuffer.append(JR_lit(" to: "));
                        stringBuffer.append(toLocationFile.getPath());
                        this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), COPY);
                    }
                } else {
                    this.copyFile_2(fromLocationFile, toLocationFile);
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                        StringMaker stringBuffer;
                        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                        stringBuffer.append(JR_lit("Copied file with new name "));
                        stringBuffer.append(JR_lit(" from: "));
                        stringBuffer.append(fromLocationFile.getPath());
                        stringBuffer.append(JR_lit(" to: "));
                        stringBuffer.append(toLocationFile.getPath());
                        this.logUtil.putF(stringBuffer.toString(), FileUtil_getInstance(), COPY);
                    }
                }
            } else if (fromLocationFile.isDirectory() && toLocationFile.isDirectory()) {
                jtemp30 = fromAbPath.toFileSystemString();
                jtemp29 = fromAbPath.toFileSystemString();
                if (jtemp29.charAt(jtemp30.length() - 1) == ((uint16)'/')) {
                    AbFile * fileArray;
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                        this.logUtil.putF(JR_lit("Copying subdirectories"), FileUtil_getInstance(), COPY);
                    }
                    fileArray = FileWrapperUtil_wrapFiles((void *)(fromLocationFile.listFiles()));
                    { int index; for (index = 0; index < JR_len(fileArray); index++) {
                        AbFile file;
                        file = fileArray[index];
                        if (file.isFile()) {
                            AbFile aFile;
                            aFile = AbFile_createAbFileWithChild(toLocationFile, file.getName());
                            this.copyFile_2(file, aFile);
                        } else if (file.isDirectory()) {
                            this.copyDirectory(file, toLocationFile);
                        } else {
                            JR_throw((Exception { }).jinit_Exception_1(JR_lit("File Copy Error")));
                        }
                    } }
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                        this.logUtil.putF(JR_lit("Copied subdirectories"), FileUtil_getInstance(), COPY);
                    }
                } else {
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                        this.logUtil.putF(JR_lit("Copyinhg directory"), FileUtil_getInstance(), COPY);
                    }
                    this.copyDirectory(fromLocationFile, toLocationFile);
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILE_)) {
                        this.logUtil.putF(JR_lit("Copied directory"), FileUtil_getInstance(), COPY);
                    }
                }
            }
            { bool jreturnValue = true; JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(this.logConfigTypeFactory.FILEERROR)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Error Copying fromAbPath: "));
                stringBuffer.append(fromAbPath.toString());
                stringBuffer.append(JR_lit(" to: "));
                stringBuffer.append(to.toString());
                this.logUtil.put(stringBuffer.toString(), FileUtil_getInstance(), COPY, e);
            }
            JR_throw(e);
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   virtual bool shouldSkip(AbFile file, JString * skipFiles)
   {
      JString jtemp31;
        int size;
        JString skipFile;
        size = JR_len(skipFiles);
        skipFile = null;
        { int index; for (index = 0; index < size; index++) {
            skipFile = skipFiles[index];
            jtemp31 = file.getPath();
            if (jtemp31.compareTo(skipFile) == 0) {
                return true;
            }
        } }
        return false;
   }
   virtual void write_2_StringString(JString filePath, JString string)
   {
      StreamUtil jtemp32;
      StringMaker jtemp33;
      StringMaker jtemp34;
      StringMaker jtemp35;
      StringMaker jtemp36;
      StringMaker jtemp37;
      StringUtil jtemp38;
        AbDataOutputStream dataOutputStream;
        dataOutputStream = null;
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            FileStreamFactory fileInputStreamFactory;
            OutputStream fileOutputStream;
            jtemp37 = (StringMaker { }).jinit_StringMaker_0();
            jtemp36 = jtemp37.append(this.WRITE_LABEL);
            jtemp35 = jtemp36.append(filePath);
            jtemp34 = jtemp35.append(this.DATA_LABEL);
            jtemp33 = jtemp34.append(string);
            PreLogUtil_put(jtemp33.toString(), this, this.WRITE_METHOD);
            fileInputStreamFactory = FileStreamFactory_getInstance();
            jtemp38 = StringUtil_getInstance();
            fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(jtemp38.EMPTY_STRING, filePath);
            dataOutputStream = (AbDataOutputStream { }).jinit_AbDataOutputStream_1(fileOutputStream);
            dataOutputStream.write(string.getBytes(), 0, string.length());
            dataOutputStream.flush();
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            jrethrow9 = jcaught9;
            }
            jtemp32 = StreamUtil_getInstance();
            jtemp32.close(dataOutputStream);
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
   virtual BasicArrayList loadFileAsList(AbFile file, int max, char * byteArray1)
   {
      FileUtil2 jtemp39;
        jtemp39 = FileUtil2_getInstance();
        return jtemp39.loadFileAsList(file, max, (void *)(byteArray1));
   }
};

FileUtil FileUtil_instance;

void FileUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileUtil_instance = (FileUtil { }).jinit_FileUtil_0();
}

FileUtil FileUtil_getInstance()
{
        return (FileUtil_jclinit(), FileUtil_instance);
}

JString FileUtil_getNewDirectory(AbFile fromFile)
{
      FilePathData jtemp17;
      AbIOSystem jtemp18;
      AbPathData jtemp19;
        JString newDirectory;
        JString separatorChar;
        int lastIndex;
        newDirectory = fromFile.getPath();
        jtemp17 = FilePathData_getInstance();
        separatorChar = jtemp17.PATH_START;
        jtemp18 = AbIOSystem_getInstance();
        if (jtemp18.isType(JR_lit("com.vobject.appengine.java.io"))) {
            jtemp19 = AbPathData_getInstance();
            separatorChar = jtemp19.SEPARATOR;
        }
        lastIndex = newDirectory.lastIndexOf_1(separatorChar);
        if (lastIndex >= newDirectory.length()) {
            newDirectory = newDirectory.substring_2(0, newDirectory.length() - 1);
            lastIndex = newDirectory.lastIndexOf_1(separatorChar);
        }
        return newDirectory.substring_2(lastIndex, newDirectory.length());
}


