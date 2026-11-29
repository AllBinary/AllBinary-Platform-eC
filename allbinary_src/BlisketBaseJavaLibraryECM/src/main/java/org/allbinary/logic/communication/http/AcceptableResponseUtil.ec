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
import "TsUtil"
import "AcceptableResponseFactory"
import "BasicArrayListD"
import "BasicArrayList"

public class AcceptableResponseUtil : JObject
{
public:
   BasicArrayList candidateVector;
   BasicArrayList tagNameVector;

   void jfields_AcceptableResponseUtil()
   {
    this.candidateVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.tagNameVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   AcceptableResponseUtil jinit_AcceptableResponseUtil_0()
   {
      jinit_JObject_0();
      jfields_AcceptableResponseUtil();
      return this;
   }
   virtual JString get_(int index)
   {
        return ((JString)(this.candidateVector.get_(index)));
   }
   virtual JString getTagName(int index)
   {
        return ((JString)(this.tagNameVector.get_(index)));
   }
   virtual int size()
   {
        return this.candidateVector.size();
   }
};

AcceptableResponseUtil AcceptableResponseUtil_instance;

void AcceptableResponseUtil_jclinit()
{
   static bool jdone = false;
      TsUtil jtemp1;
      AcceptableResponseFactory jtemp2;
   if (jdone) return;
   jdone = true;
   
   AcceptableResponseUtil_instance = (AcceptableResponseUtil { }).jinit_AcceptableResponseUtil_0();
   {
        jtemp2 = AcceptableResponseFactory_getInstance();
        jtemp1 = TsUtil_getInstance();
        jtemp1.hashCode1(jtemp2.HTML);
   }
}

AcceptableResponseUtil AcceptableResponseUtil_getInstance()
{
        return (AcceptableResponseUtil_jclinit(), AcceptableResponseUtil_instance);
}


