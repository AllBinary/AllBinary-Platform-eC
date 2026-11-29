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
// package org.allbinary.business.forward
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ForwardData : JObject
{
public:
   JString PAGE;
   JString NAME;
   JString VALUE;

   void jfields_ForwardData()
   {
    this.PAGE = JR_lit("FORWARD_PAGE");
    this.NAME = JR_lit("FORWARD_NAME");
    this.VALUE = JR_lit("FORWARD_VALUE");
   }
   ForwardData jinit_ForwardData_0()
   {
      jinit_JObject_0();
      jfields_ForwardData();
      {
      }
      return this;
   }
};

ForwardData ForwardData_instance;

void ForwardData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ForwardData_instance = (ForwardData { }).jinit_ForwardData_0();
}

ForwardData ForwardData_getInstance()
{
        return (ForwardData_jclinit(), ForwardData_instance);
}


