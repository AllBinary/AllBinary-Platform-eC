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

public class AcceptableResponse : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_AcceptableResponse()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   AcceptableResponse jinit_AcceptableResponse_3(JString candidate, JString tagName, int index)
   {
      jinit_JObject_0();
      jfields_AcceptableResponse();
      {
        AcceptableResponseUtil acceptableResponseUtil;
        this.logUtil.putF(tagName, this, this.commonStrings.CONSTRUCTOR);
        acceptableResponseUtil = AcceptableResponseUtil_getInstance();
        acceptableResponseUtil.candidateVector.addAt(index, candidate);
        acceptableResponseUtil.tagNameVector.addAt(index, tagName);
      }
      return this;
   }
};


void AcceptableResponse_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


