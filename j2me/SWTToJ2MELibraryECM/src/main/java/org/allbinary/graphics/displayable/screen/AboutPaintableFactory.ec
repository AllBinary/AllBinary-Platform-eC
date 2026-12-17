/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
// package org.allbinary.graphics.displayable.screen
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "AboutPaintable"
import "Paintable"
import "NullPaintable"

public class AboutPaintableFactory : JObject
{
public:
   Paintable * paintableArray;

   void jfields_AboutPaintableFactory()
   {
    this.paintableArray = ((Paintable *) JR_arrayOfRef(1, NullPaintable_getInstance()));
   }
   AboutPaintableFactory jinit_AboutPaintableFactory_0()
   {
      StringUtil jtemp1;
      AboutPaintable jtemp2;
      jinit_JObject_0();
      jfields_AboutPaintableFactory();
      {
        JString * INFO;
        JString * DEVELOPERS;
        jtemp1 = StringUtil_getInstance();
        INFO = ((JString *) JR_arrayOfRef(5, JR_lit("Built with the"), JR_lit("AllBinary Platform"), jtemp1.EMPTY_STRING, JR_lit("Comments or Questions:"), JR_lit("support@allbinary.com")));
        DEVELOPERS = ((JString *) JR_arrayOfRef(2, JR_lit("Developed By:"), JR_lit("Travis Berthelot")));
        jtemp2 = AboutPaintable_getInstance2((void *)(INFO), (void *)(DEVELOPERS));
        this.paintableArray = (void *)(jtemp2.getPaintableArrayInstance());
      }
      return this;
   }
};

AboutPaintableFactory AboutPaintableFactory_instance;

void AboutPaintableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AboutPaintableFactory_instance = (AboutPaintableFactory { }).jinit_AboutPaintableFactory_0();
}

AboutPaintableFactory AboutPaintableFactory_getInstance()
{
        return (AboutPaintableFactory_jclinit(), AboutPaintableFactory_instance);
}


