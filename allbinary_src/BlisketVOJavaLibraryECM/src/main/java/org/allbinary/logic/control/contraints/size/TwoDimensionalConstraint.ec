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
// package org.allbinary.logic.control.contraints.size
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TwoDimensionalConstraintInterface"
import "SizeConstraintInterface"
import "Node"

public class TwoDimensionalConstraint : JObject
{
public:
   JObject widthSizeConstraintInterface;
   JObject heightSizeConstraintInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TwoDimensionalConstraintInterface") || JObject::jimplements(jname);
   }
   TwoDimensionalConstraint jinit_TwoDimensionalConstraint_1(Node node)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getHeight()
   {
        return this.heightSizeConstraintInterface;
   }
   virtual JObject getWidth()
   {
        return this.widthSizeConstraintInterface;
   }
   virtual void setHeight(JObject heightSizeConstraintInterface)
   {
        this.heightSizeConstraintInterface = heightSizeConstraintInterface;
   }
   virtual void setWidth(JObject widthSizeConstraintInterface)
   {
        this.widthSizeConstraintInterface = widthSizeConstraintInterface;
   }
};


void TwoDimensionalConstraint_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


