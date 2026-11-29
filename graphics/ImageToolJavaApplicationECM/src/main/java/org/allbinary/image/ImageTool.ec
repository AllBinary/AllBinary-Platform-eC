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
// package org.allbinary.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "EventQueue"
import "ARunnable"
import "CommonStrings"
import "ImageToolJFrame"

public class ImageTool : JObject
{
public:
   LogUtil logUtil;

   void jfields_ImageTool()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ImageTool jinit_ImageTool_0()
   {
      jinit_JObject_0();
      jfields_ImageTool();
      {
      }
      return this;
   }
};


void ImageTool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void ImageTool_main_(JString * args)
{
        EventQueue_invokeLater(null /* Java anonymous class of ARunnable: not converted */);
}


