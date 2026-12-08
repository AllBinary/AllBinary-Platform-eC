/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "StreamUtil"
import "AbFileInputStream"
import "SimpleFileUtil"
import "BasicArrayList"
import "AbFile"

public class FileUtil2 : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   StreamUtil streamUtil;

   void jfields_FileUtil2()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.streamUtil = StreamUtil_getInstance();
   }
   FileUtil2 jinit_FileUtil2_0()
   {
      jinit_JObject_0();
      jfields_FileUtil2();
      {
      }
      return this;
   }
   virtual BasicArrayList loadFileAsList(AbFile file, int max, char * byteArray1)
   {
      SimpleFileUtil jtemp1;
        AbFileInputStream inputStream;
        inputStream = null;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            inputStream = AbFileInputStream_createFromAbFile(file);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        jtemp1 = SimpleFileUtil_getInstance();
        return jtemp1.loadFileAsList(inputStream, max, (void *)(byteArray1));
   }
};

FileUtil2 FileUtil2_instance;

void FileUtil2_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileUtil2_instance = (FileUtil2 { }).jinit_FileUtil2_0();
}

FileUtil2 FileUtil2_getInstance()
{
        return (FileUtil2_jclinit(), FileUtil2_instance);
}


