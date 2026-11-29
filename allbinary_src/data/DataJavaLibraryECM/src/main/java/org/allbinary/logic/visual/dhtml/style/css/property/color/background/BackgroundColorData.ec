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
// package org.allbinary.logic.visual.dhtml.style.css.property.color.background
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BackgroundColorData : JObject
{
public:
   JString VALUE;

   void jfields_BackgroundColorData()
   {
    this.VALUE = JR_lit("background-color");
   }
   BackgroundColorData jinit_BackgroundColorData_0()
   {
      jinit_JObject_0();
      jfields_BackgroundColorData();
      {
      }
      return this;
   }
};

BackgroundColorData BackgroundColorData_instance;

void BackgroundColorData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BackgroundColorData_instance = (BackgroundColorData { }).jinit_BackgroundColorData_0();
}

BackgroundColorData BackgroundColorData_getInstance()
{
        return (BackgroundColorData_jclinit(), BackgroundColorData_instance);
}


