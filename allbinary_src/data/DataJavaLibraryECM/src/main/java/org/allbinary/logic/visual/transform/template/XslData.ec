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
// package org.allbinary.logic.visual.transform.template
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class XslData : JObject
{
public:
   JString NAME;
   JString ROOT_IMPORT_URI;

   void jfields_XslData()
   {
    this.NAME = JR_lit("XSL_NAME");
    this.ROOT_IMPORT_URI = JR_lit("ROOT_IMPORT_URI");
   }
   XslData jinit_XslData_0()
   {
      jinit_JObject_0();
      jfields_XslData();
      {
      }
      return this;
   }
};

XslData XslData_instance;

void XslData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   XslData_instance = (XslData { }).jinit_XslData_0();
}

XslData XslData_getInstance()
{
        return (XslData_jclinit(), XslData_instance);
}


