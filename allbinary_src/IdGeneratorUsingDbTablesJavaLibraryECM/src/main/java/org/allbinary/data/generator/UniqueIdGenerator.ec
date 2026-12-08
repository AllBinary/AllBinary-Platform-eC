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
import "IdGeneratorEntity"
import "IdGeneratorEntityFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "IOException"

public class UniqueIdGenerator : JObject
{
public:
   LogUtil logUtil;
   IdGeneratorEntity idGeneratorEntity;
   JString name;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "IdGeneratorInterface") || JObject::jimplements(jname);
   }

   void jfields_UniqueIdGenerator()
   {
    this.logUtil = LogUtil_getInstance();
   }
   UniqueIdGenerator jinit_UniqueIdGenerator_0()
   {
      jinit_JObject_0();
      jfields_UniqueIdGenerator();
      {
        this.idGeneratorEntity = ((IdGeneratorEntity)(IdGeneratorEntityFactory_getInstance()));
      }
      return this;
   }
   virtual void initialize(int value)
   {
      Long jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList vector;
            vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            vector.add(this.name);
            jtemp1 = Long_valueOf(value);
            vector.add(jtemp1.toString());
            this.idGeneratorEntity.insert(vector);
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
        this.name = name;
   }
   virtual JString getNext()
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Long idLong;
            Long newValue;
            idLong = this.idGeneratorEntity.get_(this.name);
            newValue = Long_valueOf(idLong.longValue() + 1);
            this.idGeneratorEntity.update_2(this.name, newValue);
            { JString jreturnValue = idLong.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.IDLOGGING)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("getNext"), e);
            }
            return JR_lit("Error");
            }
            else jrethrow2 = jcaught2;
            }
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


