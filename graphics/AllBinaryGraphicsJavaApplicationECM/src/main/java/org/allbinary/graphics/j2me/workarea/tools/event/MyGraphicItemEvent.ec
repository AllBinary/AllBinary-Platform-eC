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
// package org.allbinary.graphics.j2me.workarea.tools.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "EventObject"
import "MyGraphicItemEventSource"
import "MutableTreeNode"

public class MyGraphicItemEvent : EventObject
{
public:
   MyGraphicItemEvent jinit_MyGraphicItemEvent_1(JObject source)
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
        MyGraphicItemEventSource myEventSource;
        myEventSource = ((MyGraphicItemEventSource)(this.getSource()));
        return myEventSource.getCommand();
   }
   virtual MutableTreeNode getTreeNode()
   {
        MyGraphicItemEventSource myEventSource;
        myEventSource = ((MyGraphicItemEventSource)(this.getSource()));
        return myEventSource.getTreeNode();
   }
   virtual double getAngle()
   {
        MyGraphicItemEventSource myEventSource;
        myEventSource = ((MyGraphicItemEventSource)(this.getSource()));
        return myEventSource.getAngle();
   }
};


void MyGraphicItemEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


