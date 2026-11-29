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
import "MutableTreeNode"

public class MyCanvasEventSource : JObject
{
public:
   JString command;
   MutableTreeNode treeNode;
   double angle;

   void jfields_MyCanvasEventSource()
   {
    this.angle = 0.0;
   }
   MyCanvasEventSource jinit_MyCanvasEventSource_2(JString command, MutableTreeNode treeNode)
   {
      jinit_JObject_0();
      jfields_MyCanvasEventSource();
      {
        this.command = command;
        this.treeNode = treeNode;
      }
      return this;
   }
   MyCanvasEventSource jinit_MyCanvasEventSource_3(JString command, double angle, MutableTreeNode treeNode)
   {
      jinit_JObject_0();
      jfields_MyCanvasEventSource();
      {
        this.command = command;
        this.treeNode = treeNode;
        this.setAngle(angle);
      }
      return this;
   }
   virtual JString getCommand()
   {
        return this.command;
   }
   virtual MutableTreeNode getTreeNode()
   {
        return this.treeNode;
   }
   virtual double getAngle()
   {
        return this.angle;
   }
   virtual void setAngle(double angle)
   {
        this.angle = angle;
   }
};


void MyCanvasEventSource_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


