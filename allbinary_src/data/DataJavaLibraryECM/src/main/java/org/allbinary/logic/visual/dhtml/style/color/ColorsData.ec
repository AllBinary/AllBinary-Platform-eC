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
// package org.allbinary.logic.visual.dhtml.style.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ColorsData : JObject
{
public:
   JString NAME;

   void jfields_ColorsData()
   {
    this.NAME = JR_lit("COLORS_NAME");
   }
   ColorsData jinit_ColorsData_0()
   {
      jinit_JObject_0();
      jfields_ColorsData();
      {
      }
      return this;
   }
};

ColorsData ColorsData_instance;

void ColorsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ColorsData_instance = (ColorsData { }).jinit_ColorsData_0();
}

ColorsData ColorsData_getInstance()
{
        return (ColorsData_jclinit(), ColorsData_instance);
}


