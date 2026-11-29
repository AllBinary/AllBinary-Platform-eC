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
// package org.allbinary.logic.visual.transform.template.customizer.bodies
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BodyData : JObject
{
public:
   JString NAME;
   JString VIEWNAMEKEY;
   int MIN;

   void jfields_BodyData()
   {
    this.NAME = JR_lit("BODY_NAME");
    this.VIEWNAMEKEY = JR_lit("Body");
    this.MIN = 0;
   }
   BodyData jinit_BodyData_0()
   {
      jinit_JObject_0();
      jfields_BodyData();
      {
      }
      return this;
   }
};

BodyData BodyData_instance;

void BodyData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BodyData_instance = (BodyData { }).jinit_BodyData_0();
}

BodyData BodyData_getInstance()
{
        return (BodyData_jclinit(), BodyData_instance);
}


