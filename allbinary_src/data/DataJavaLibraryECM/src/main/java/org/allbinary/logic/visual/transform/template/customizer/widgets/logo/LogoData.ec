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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class LogoData : JObject
{
public:
   JString NAME;
   JString IMAGEPATH;
   JString IMAGEFILENAME;
   JString IMAGE;

   void jfields_LogoData()
   {
    this.NAME = JR_lit("LOGO_NAME");
    this.IMAGEPATH = JR_lit("LOGO_IMAGE_PATH");
    this.IMAGEFILENAME = JR_lit("LOGO_IMAGE_FILE_NAME");
    this.IMAGE = JR_lit("LOGO_IMAGE");
   }
   LogoData jinit_LogoData_0()
   {
      jinit_JObject_0();
      jfields_LogoData();
      {
      }
      return this;
   }
};

LogoData LogoData_instance;

void LogoData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogoData_instance = (LogoData { }).jinit_LogoData_0();
}

LogoData LogoData_getInstance()
{
        return (LogoData_jclinit(), LogoData_instance);
}


