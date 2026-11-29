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
// package org.allbinary.data.generator
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "IdGeneratorInterface"
import "LogUtil"
import "AbFile"
import "DataOutputStreamFactory"
import "AbDataOutputStream"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "AbDataInputStream"
import "StreamUtil"
import "AbFileInputStream"
import "AbFileOutputStream"
import "IOException"

public class UniqueIdGenerator : JObject
{
public:
   LogUtil logUtil;
   AbFile newFile;
   int64 id;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "IdGeneratorInterface") || JObject::jimplements(jname);
   }

   void jfields_UniqueIdGenerator()
   {
    this.logUtil = LogUtil_getInstance();
    this.id = 0LL;
   }
   UniqueIdGenerator jinit_UniqueIdGenerator_0()
   {
      jinit_JObject_0();
      jfields_UniqueIdGenerator();
      {
      }
      return this;
   }
   virtual void initialize(int value)
   {
      DataOutputStreamFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbDataOutputStream idData;
            this.newFile.createNewFile();
            jtemp1 = DataOutputStreamFactory_getInstance();
            idData = jtemp1.getInstanceForAbFile(this.newFile);
            idData.writeLong(value);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.IDLOGGING)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("initialize"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void setFile(JString filePathName, JString name)
   {
        this.newFile = AbFile_createAbFile(filePathName);
   }
   virtual JString getNext()
   {
      StreamUtil jtemp3;
      StreamUtil jtemp4;
      LogConfigTypeFactory jtemp5;
        AbDataInputStream idData;
        AbDataOutputStream idOutData;
        idData = null;
        idOutData = null;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            AbFileInputStream idFile;
            AbFileOutputStream idOutFile;
            Long idLong;
            idFile = AbFileInputStream_createFromAbFile(this.newFile);
            idData = (AbDataInputStream { }).jinit_AbDataInputStream_1(idFile);
            this.id = idData.readLong();
            idOutFile = AbFileOutputStream_createFromAbFile(this.newFile);
            idOutData = (AbDataOutputStream { }).jinit_AbDataOutputStream_1(idOutFile);
            idOutData.writeLong(this.id + 1LL);
            idLong = (Long { }).jinit_Long_1(this.id);
            { JString jreturnValue = idLong.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.IDLOGGING)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("getNext"), e);
            }
            return JR_lit("Error");
            }
            else jrethrow2 = jcaught2;
            }
            jtemp3 = StreamUtil_getInstance();
            jtemp3.close(idData);
            jtemp4 = StreamUtil_getInstance();
            jtemp4.close(idOutData);
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

JString UniqueIdGenerator_EXT;

void UniqueIdGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UniqueIdGenerator_EXT = JR_lit(".unq");
}


