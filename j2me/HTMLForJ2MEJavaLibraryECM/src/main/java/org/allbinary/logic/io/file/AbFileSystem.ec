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
import "StringUtil"
import "InputStream"

//HTMLForJ2ME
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
        return false;
   }
   virtual bool isDirectory(JString path)
   {
        return false;
   }
   virtual JString * getFilesAsStringArrayForPath(JString currentDirPath)
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.getArrayInstance();
   }
   virtual JString readAsString_1(JString fileName)
   {
        char * bytes;
        bytes = ((char *) JR_newArray(sizeof(char), 1000000));
        return this.readAsString_2(fileName, (void *)(bytes));
   }
   virtual JString readAsString_2(JString fileName, char * bytes)
   {
      StringUtil jtemp2;
        jtemp2 = StringUtil_getInstance();
        return jtemp2.EMPTY_STRING;
   }
   virtual bool close(JObject closeable)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (closeable != null) {
                InputStream inputStream;
                inputStream = (((InputStream)(closeable)));
                inputStream.close();
            }
            { bool jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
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


