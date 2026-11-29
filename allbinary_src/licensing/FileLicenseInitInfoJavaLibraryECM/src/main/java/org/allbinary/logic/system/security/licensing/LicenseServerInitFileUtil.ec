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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "SimpleFileUtil"
import "OutputStream"
import "LicenseInitInfoUtil"
import "StringUtil"
import "FileFactory"
import "StreamUtil"
import "ResourceUtil"
import "InputStream"
import "FileStreamFactory"

public class LicenseServerInitFileUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   OutputStream NULL_OUTPUT_STREAM;

   void jfields_LicenseServerInitFileUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.NULL_OUTPUT_STREAM = SimpleFileUtil_nullOutputStream();
   }

   LicenseServerInitFileUtil jinit_LicenseServerInitFileUtil_0()
   {
      jinit_JObject_0();
      jfields_LicenseServerInitFileUtil();
      return this;
   }
   virtual void init()
   {
      LicenseInitInfoUtil jtemp1;
      LicenseInitInfoUtil jtemp2;
      StringUtil jtemp3;
      FileFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString filePath;
            jtemp1 = LicenseInitInfoUtil_getInstance();
            filePath = jtemp1.INITFILENAME;
            jtemp3 = StringUtil_getInstance();
            jtemp2 = LicenseInitInfoUtil_getInstance();
            jtemp2.setFilePath(jtemp3.EMPTY_STRING);
            jtemp4 = FileFactory_getInstance();
            if (jtemp4.isFile(filePath)) {
                this.logUtil.putF(JR_lit("Using Existing License File"), this, this.commonStrings.INIT);
            } else {
                this.write();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void write()
   {
      StreamUtil jtemp5;
      LicenseInitInfoUtil jtemp6;
      StringUtil jtemp7;
        OutputStream fileOutputStream;
        fileOutputStream = this.NULL_OUTPUT_STREAM;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            ResourceUtil resourceUtil;
            JString filePath;
            InputStream inputStream;
            FileStreamFactory fileStreamFactory;
            int b;
            int index;
            resourceUtil = ResourceUtil_getInstance();
            jtemp6 = LicenseInitInfoUtil_getInstance();
            filePath = jtemp6.INITFILENAME;
            inputStream = resourceUtil.getResourceAsStream(filePath);
            this.logUtil.putF(JR_lit("Writing Default License File"), this, this.commonStrings.INIT);
            fileStreamFactory = FileStreamFactory_getInstance();
            jtemp7 = StringUtil_getInstance();
            fileOutputStream = fileStreamFactory.getFileOutputStreamInstance(jtemp7.EMPTY_STRING, filePath);
            b = 0;
            index = 0;
            while (true) {
                b = inputStream.read_0();
                if (b == -1) {
                    break;
                }
                fileOutputStream.write_1_int(b);
                index++;
            }
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Wrote Bytes: ")), JR_ofInt(index)), this, this.commonStrings.INIT);
            fileOutputStream.flush();
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            }
            else jrethrow2 = jcaught2;
            }
            jtemp5 = StreamUtil_getInstance();
            jtemp5.close(fileOutputStream);
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void LicenseServerInitFileUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


