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
// package org.allbinary.logic.system.security.licensing.registration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "FileFactory"
import "CommonStrings"
import "FileStreamFactory"
import "StringUtil"
import "InputStream"
import "DataInputStream"
import "PreLogUtil"
import "StringMaker"
import "AbDataOutputStream"
import "StreamUtil"
import "OutputStream"

public class RegistrationConfiguration : JObject
{
public:
   LogUtil logUtil;
   JString registrationCode;
   JString NAME;
   JString FILE_;

   void jfields_RegistrationConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
    this.registrationCode = JR_lit("No Registration Code");
    this.NAME = JR_lit("registrationid");
    this.FILE_ = JR_lit("Registration.dat");
   }
   RegistrationConfiguration jinit_RegistrationConfiguration_0()
   {
      FileFactory jtemp1;
      jinit_JObject_0();
      jfields_RegistrationConfiguration();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = FileFactory_getInstance();
            if (jtemp1.isFile(this.FILE_)) {
                this.read();
            } else {
                this.write();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   void read()
   {
      StringUtil jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        FileStreamFactory fileInputStreamFactory;
        InputStream fileInputStream;
        DataInputStream dataInputStream;
        fileInputStreamFactory = FileStreamFactory_getInstance();
        jtemp2 = StringUtil_getInstance();
        fileInputStream = fileInputStreamFactory.getFileInputStreamInstance(jtemp2.EMPTY_STRING, this.FILE_);
        dataInputStream = (DataInputStream { }).jinit_DataInputStream_1(fileInputStream);
        this.setRegistrationCode(dataInputStream.readUTF());
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(JR_lit("Read Configuration: "));
        jtemp3 = jtemp4.append(this.toString());
        PreLogUtil_put(jtemp3.toString(), this, JR_lit("read"));
   }
   virtual void write()
   {
      StreamUtil jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringUtil jtemp10;
        AbDataOutputStream dataOutputStream;
        dataOutputStream = null;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            FileStreamFactory fileInputStreamFactory;
            OutputStream fileOutputStream;
            jtemp9 = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = jtemp9.append(JR_lit("Write Configuration: "));
            jtemp7 = jtemp8.append(this.toString());
            this.logUtil.putF(jtemp7.toString(), this, JR_lit("write"));
            fileInputStreamFactory = FileStreamFactory_getInstance();
            jtemp10 = StringUtil_getInstance();
            fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(jtemp10.EMPTY_STRING, this.FILE_);
            dataOutputStream = (AbDataOutputStream { }).jinit_AbDataOutputStream_1(fileOutputStream);
            dataOutputStream.writeUTF(this.getRegistrationCode());
            dataOutputStream.flush();
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            jrethrow2 = jcaught2;
            }
            jtemp6 = StreamUtil_getInstance();
            jtemp6.close(dataOutputStream);
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString toString()
   {
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
        jtemp13 = (StringMaker { }).jinit_StringMaker_0();
        jtemp12 = jtemp13.append(JR_lit("Registration Code: "));
        jtemp11 = jtemp12.append(this.getRegistrationCode());
        return jtemp11.toString();
   }
   virtual void setRegistrationCode(JString registrationCode)
   {
        this.registrationCode = registrationCode;
   }
   virtual JString getRegistrationCode()
   {
        return this.registrationCode;
   }
};

RegistrationConfiguration RegistrationConfiguration_SINGLETON;

void RegistrationConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RegistrationConfiguration_SINGLETON = (RegistrationConfiguration { }).jinit_RegistrationConfiguration_0();
}

RegistrationConfiguration RegistrationConfiguration_getInstance()
{
        return (RegistrationConfiguration_jclinit(), RegistrationConfiguration_SINGLETON);
}


