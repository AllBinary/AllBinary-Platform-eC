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
// package org.allbinary.logic.visual.theme
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ThemeData : JObject
{
public:
   JString NAME;
   JString PATH;
   JString PREVIEW_IMAGE_NAME;
   JString PREVIEW_IMAGE_PATH;

   void jfields_ThemeData()
   {
    this.NAME = JR_lit("THEME_NAME");
    this.PATH = JR_lit("THEME_PATH");
    this.PREVIEW_IMAGE_NAME = JR_lit("THEME_PREVIEW_IMAGE_NAME");
    this.PREVIEW_IMAGE_PATH = JR_lit("THEME_PREVIEW_IMAGE_PATH");
   }
   ThemeData jinit_ThemeData_0()
   {
      jinit_JObject_0();
      jfields_ThemeData();
      {
      }
      return this;
   }
};

ThemeData ThemeData_instance;

void ThemeData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThemeData_instance = (ThemeData { }).jinit_ThemeData_0();
}

ThemeData ThemeData_getInstance()
{
        return (ThemeData_jclinit(), ThemeData_instance);
}


