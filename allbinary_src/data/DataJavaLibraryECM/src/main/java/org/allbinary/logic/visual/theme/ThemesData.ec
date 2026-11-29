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

public class ThemesData : JObject
{
public:
   JString NAME;

   void jfields_ThemesData()
   {
    this.NAME = JR_lit("THEMES_NAME");
   }
   ThemesData jinit_ThemesData_0()
   {
      jinit_JObject_0();
      jfields_ThemesData();
      {
      }
      return this;
   }
};

ThemesData ThemesData_instance;

void ThemesData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThemesData_instance = (ThemesData { }).jinit_ThemesData_0();
}

ThemesData ThemesData_getInstance()
{
        return (ThemesData_jclinit(), ThemesData_instance);
}


