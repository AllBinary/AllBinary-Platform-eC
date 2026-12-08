/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
import "CommonStrings"
import "File"
import "StringUtil"
import "NullUtil"
import "FileInputStream"
import "InputStream"

//J2SEForJ2ME
public class AbFileSystem : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_AbFileSystem()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }

   AbFileSystem jinit_AbFileSystem_0()
   {
      jinit_JObject_0();
      jfields_AbFileSystem();
      return this;
   }
   virtual bool isDirectoryOrFile(JString path)
   {
        File file;
        file = (File { }).jinit_File_1(path);
        return file.isDirectory() || file.isFile();
   }
   virtual bool isDirectory(JString path)
   {
      File jtemp1;
        jtemp1 = (File { }).jinit_File_1(path);
        return jtemp1.isDirectory();
   }
   virtual JString * getFilesAsStringArrayForPath(JString currentDirPath)
   {
      StringUtil jtemp2;
        File file;
        file = (File { }).jinit_File_1(currentDirPath);
        if (file.exists()) {
            return file.list_0();
        } else {
            jtemp2 = StringUtil_getInstance();
            return jtemp2.getArrayInstance();
        }
   }
   virtual JString readAsString_1(JString fileName)
   {
        char * bytes;
        bytes = ((char *) JR_newArray(sizeof(char), 1000000));
        return this.readAsString_2(fileName, (void *)(bytes));
   }
   virtual JString readAsString_2(JString fileName, char * bytes)
   {
      NullUtil jtemp3;
      StringUtil jtemp4;
        JObject closeable;
        jtemp3 = NullUtil_getInstance();
        closeable = jtemp3.NULL_OBJECT;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InputStream idFile;
            int size;
            idFile = (FileInputStream { }).jinit_FileInputStream_1(fileName);
            closeable = idFile;
            size = idFile.readBytes(bytes, 0, JR_len(bytes));
            if (size > 0) {
                { JString jreturnValue = JString_fromBytes((void *)(bytes), 0, size); JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("readAsString"), e);
            }
            else jrethrow1 = jcaught1;
            }
            this.close(closeable);
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        jtemp4 = StringUtil_getInstance();
        return jtemp4.EMPTY_STRING;
   }
   virtual bool close(JObject closeable)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (closeable != null) {
                InputStream inputStream;
                inputStream = (((InputStream)(closeable)));
                inputStream.close();
            }
            { bool jreturnValue = true; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

AbFileSystem AbFileSystem_instance;

void AbFileSystem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbFileSystem_instance = (AbFileSystem { }).jinit_AbFileSystem_0();
}

AbFileSystem AbFileSystem_getInstance()
{
        return (AbFileSystem_jclinit(), AbFileSystem_instance);
}

void AbFileSystem_main_(JString * args)
{
      AbFileSystem jtemp5;
        bool isDirectory;
        jtemp5 = AbFileSystem_getInstance();
        isDirectory = jtemp5.isDirectory(JR_lit("c:"));
        JR_println(JR_ofString(JR_concat(JR_ofString(JR_lit("isDirectory: ")), JR_ofBool(isDirectory))));
}


