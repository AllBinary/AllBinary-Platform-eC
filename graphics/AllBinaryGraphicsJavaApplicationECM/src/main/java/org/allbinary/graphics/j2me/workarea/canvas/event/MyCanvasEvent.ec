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
// package org.allbinary.graphics.j2me.workarea.canvas.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "EventObject"
import "MyCanvasEventSource"
import "MutableTreeNode"

public class MyCanvasEvent : EventObject
{
public:
   MyCanvasEvent jinit_MyCanvasEvent_1(JObject source)
   {
      {
        jinit_EventObject_1(source);
      }
      return this;
   }
   virtual JObject getSource()
   {
        return EventObject::getSource();
   }
   virtual JString toString()
   {
        return EventObject::toString();
   }
   virtual JString getCommand()
   {
        MyCanvasEventSource myEventSource;
        myEventSource = ((MyCanvasEventSource)(this.getSource()));
        return myEventSource.getCommand();
   }
   virtual MutableTreeNode getTreeNode()
   {
        MyCanvasEventSource myEventSource;
        myEventSource = ((MyCanvasEventSource)(this.getSource()));
        return myEventSource.getTreeNode();
   }
   virtual double getAngle()
   {
        MyCanvasEventSource myEventSource;
        myEventSource = ((MyCanvasEventSource)(this.getSource()));
        return myEventSource.getAngle();
   }
};


void MyCanvasEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


