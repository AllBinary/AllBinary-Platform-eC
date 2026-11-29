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
import "PointsInterface"
import "BasicArrayList"
import "BasicArrayListD"

public class Points : JObject
{
public:
   BasicArrayList pointVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PointsInterface") || JObject::jimplements(jname);
   }
   Points jinit_Points_0()
   {
      jinit_JObject_0();
      {
        this.pointVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual void init()
   {
        this.pointVector.clear();
   }
   virtual BasicArrayList getPoints()
   {
        return this.pointVector;
   }
   virtual void addPoints(BasicArrayList vector)
   {
        this.pointVector.addAll2(vector);
   }
   virtual bool isValid()
   {
        if (this.pointVector.size() > 1) {
            return true;
        } else {
            return false;
        }
   }
   virtual int getSize()
   {
        return this.pointVector.size();
   }
};


void Points_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


