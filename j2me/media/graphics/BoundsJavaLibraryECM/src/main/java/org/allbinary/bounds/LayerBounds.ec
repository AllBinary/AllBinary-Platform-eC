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
// package org.allbinary.bounds
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BoundsChangeEventListener"
import "LogUtil"
import "Rectangle"
import "BoundsVisitorInterface"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "BoundsChangeEvent"

public class LayerBounds : JObject
{
public:
   LogUtil logUtil;
   Rectangle rectangle;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BoundsChangeEventListener") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_LayerBounds()
   {
    this.logUtil = LogUtil_getInstance();
   }
   LayerBounds jinit_LayerBounds_1(Rectangle rectangle)
   {
      jinit_JObject_0();
      jfields_LayerBounds();
      {
        this.rectangle = rectangle;
      }
      return this;
   }
   virtual Rectangle getRectangleP()
   {
        return this.rectangle;
   }
   virtual void visit(JObject boundsVisitorInterface)
   {
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp1;
        jtemp1 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp1.PERFORMANCE_MESSAGE, this);
   }
   virtual void onBoundsChangeEvent(BoundsChangeEvent boundsChangeEvent)
   {
        this.rectangle = boundsChangeEvent.getRectangle();
   }
};


void LayerBounds_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


