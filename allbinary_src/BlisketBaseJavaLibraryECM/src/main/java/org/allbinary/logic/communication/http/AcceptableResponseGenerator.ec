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
// package org.allbinary.logic.communication.http
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "AcceptableResponseUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HttpServletRequest"

public class AcceptableResponseGenerator : JObject
{
public:
   LogUtil logUtil;

   void jfields_AcceptableResponseGenerator()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AcceptableResponseGenerator jinit_AcceptableResponseGenerator_0()
   {
      jinit_JObject_0();
      jfields_AcceptableResponseGenerator();
      {
      }
      return this;
   }
   virtual JString get_(HttpServletRequest httpServletRequest)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AcceptableResponseUtil acceptableResponseUtil;
            JString acceptable;
            JString result;
            acceptableResponseUtil = AcceptableResponseUtil_getInstance();
            acceptable = httpServletRequest.getHeader(JR_lit("accept"));
            result = acceptableResponseUtil.getTagName(0);
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.HTTP)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Request Type: ")), JR_ofString(acceptable)), this, commonStrings.GET);
            }
            if (acceptable != null) {
                int size;
                size = acceptableResponseUtil.size();
                { int index; for (index = 0; index < size; index++) {
                    if (acceptable.compareTo(acceptableResponseUtil.get_(index)) == 0) {
                        result = acceptableResponseUtil.getTagName(index);
                    }
                } }
            }
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.HTTP)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Response Type: ")), JR_ofString(result)), this, commonStrings.GET);
            }
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.HTTPERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

AcceptableResponseGenerator AcceptableResponseGenerator_instance;

void AcceptableResponseGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AcceptableResponseGenerator_instance = (AcceptableResponseGenerator { }).jinit_AcceptableResponseGenerator_0();
}

AcceptableResponseGenerator AcceptableResponseGenerator_getInstance()
{
        return (AcceptableResponseGenerator_jclinit(), AcceptableResponseGenerator_instance);
}


