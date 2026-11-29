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
// package org.allbinary.graphics.j2me.workarea.tools
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GraphicsItemInterfaceFactoryInterface"
import "SelectionTool"
import "GraphicItemInterface"
import "CanvasJPanel"

public class SelectionToolFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GraphicsItemInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   SelectionToolFactory jinit_SelectionToolFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getInstance1(CanvasJPanel canvasJPanel)
   {
        return (SelectionTool { }).jinit_SelectionTool_1(canvasJPanel);
   }
};


void SelectionToolFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


