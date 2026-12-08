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
// package org.allbinary.logic.io.file.zip
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "AbFile"
import "ZipOutputStream"
import "AbFileOutputStream"
import "StreamUtil"
import "StringMaker"
import "AbFileInputStream"
import "ZipEntry"
import "BasicArrayList"
import "ZipInputStream"
import "FileUtil"
import "DataOutputStreamFactory"
import "AbDataOutputStream"

public class ZipFileUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_ZipFileUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }

   ZipFileUtil jinit_ZipFileUtil_0()
   {
      jinit_JObject_0();
      jfields_ZipFileUtil();
      return this;
   }
   virtual void create(JString outFilename, BasicArrayList fileBasicArrayList)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbFile zipFile;
            ZipOutputStream outputStream;
            StreamUtil streamUtil;
            StringMaker stringBuffer;
            char * byteArray;
            AbFileInputStream fileInputStream;
            int size;
            int current;
            zipFile = AbFile_createAbFile(outFilename);
            if (zipFile.exists()) {
                zipFile.delete_();
            }
            zipFile.createNewFile();
            outputStream = (ZipOutputStream { }).jinit_ZipOutputStream_1(AbFileOutputStream_createFromAbFile(zipFile));
            streamUtil = StreamUtil_getInstance();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            byteArray = ((char *) JR_newArray(sizeof(char), 16384));
            fileInputStream = null;
            size = fileBasicArrayList.size();
            current = 0;
            { int i; for (i = 0; i < size; i++) {
                AbFile file;
                file = ((AbFile)(fileBasicArrayList.get_(i)));
                if (file.isDirectory()) {
                } else if (file.isFile()) {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.appendint(current);
                    stringBuffer.append(JR_lit(" Creating Zip File Entry: "));
                    stringBuffer.append(file.getPath());
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("create()"));
                    {
                        JR_Frame jtry2;
                        Throwable jrethrow2 = null;
                        JR_push(&jtry2);
                        if (setjmp(jtry2.buf) == 0) {
                        fileInputStream = AbFileInputStream_createFromAbFile(file);
                        outputStream.putNextEntry((ZipEntry { }).jinit_ZipEntry_1(file.getPath()));
                        streamUtil.get_(fileInputStream, outputStream, (void *)(byteArray));
                        outputStream.closeEntry();
                        streamUtil.close(fileInputStream);
                        JR_pop(&jtry2);
                        } else {
                        Throwable jcaught2 = jtry2.exception;
                        if (JR_isA(jcaught2, class(Exception))) {
                        Exception e = (Exception)jcaught2;
                        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Skipping File (Probably Local): ")), JR_ofObject(file.getPath())), this, JR_lit("create()"));
                        }
                        else jrethrow2 = jcaught2;
                        }
                        if (jrethrow2 != null) JR_throw(jrethrow2);
                    }
                }
                current++;
            } }
            streamUtil.close(outputStream);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("create"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void unzip(JString path, AbFile zipFile, JString fileName)
   {
      StreamUtil jtemp1;
      DataOutputStreamFactory jtemp2;
        char * buffer;
        ZipInputStream inputStream;
        buffer = ((char *) JR_newArray(sizeof(char), 16384));
        inputStream = null;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            ZipEntry zipEntry;
            StringMaker stringBuffer;
            FileUtil fileUtil;
            inputStream = (ZipInputStream { }).jinit_ZipInputStream_1(AbFileInputStream_createFromAbFile(zipFile));
            zipEntry = null;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            fileUtil = FileUtil_getInstance();
            while (((zipEntry = inputStream.getNextEntry())) != null) {
                JString entryName;
                entryName = zipEntry.getName();
                if (zipEntry.isDirectory()) {
                } else {
                    AbFile entryFile;
                    AbDataOutputStream dataOutputStream;
                    entryFile = AbFile_createAbFile(JR_concat(JR_ofString(path), JR_ofString(entryName)));
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append(JR_lit("ZipEntry Name: "));
                    stringBuffer.append(entryName);
                    stringBuffer.append(JR_lit(" isFile: "));
                    stringBuffer.appendboolean(entryFile.isFile());
                    stringBuffer.append(JR_lit(" isDirectory: "));
                    stringBuffer.appendboolean(entryFile.isDirectory());
                    stringBuffer.append(JR_lit(" getParent: "));
                    stringBuffer.append(entryFile.getParent());
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("unzip"));
                    jtemp2 = DataOutputStreamFactory_getInstance();
                    dataOutputStream = jtemp2.getInstanceForAbFile(entryFile);
                    fileUtil.write_3(inputStream, dataOutputStream, (void *)(buffer));
                }
                inputStream.closeEntry();
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            jrethrow3 = jcaught3;
            }
            jtemp1 = StreamUtil_getInstance();
            jtemp1.close(inputStream);
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};

ZipFileUtil ZipFileUtil_instance;

void ZipFileUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ZipFileUtil_instance = (ZipFileUtil { }).jinit_ZipFileUtil_0();
}

ZipFileUtil ZipFileUtil_getInstance()
{
        return (ZipFileUtil_jclinit(), ZipFileUtil_instance);
}


