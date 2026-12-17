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
// package org.allbinary.direction
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MathAngle"
import "AngleFactory"
import "DirectionFactory"
import "Direction"

public class DirectionUtil : JObject
{
public:
   MathAngle * directionArray;
   MathAngle * directionArray2;

   void jfields_DirectionUtil()
   {
    this.directionArray = ((MathAngle *) JR_newArray(sizeof(MathAngle), 10));
    this.directionArray2 = ((MathAngle *) JR_newArray(sizeof(MathAngle), 10));
   }
   DirectionUtil jinit_DirectionUtil_0()
   {
      jinit_JObject_0();
      jfields_DirectionUtil();
      {
        AngleFactory angleFactory;
        DirectionFactory directionFactory;
        angleFactory = AngleFactory_getInstance();
        directionFactory = DirectionFactory_getInstance();
        this.directionArray[JR_index((void *)(this.directionArray), directionFactory.LEFT.getValue())] = angleFactory.LEFT;
        this.directionArray[JR_index((void *)(this.directionArray), directionFactory.RIGHT.getValue())] = angleFactory.RIGHT;
        this.directionArray[JR_index((void *)(this.directionArray), directionFactory.UP.getValue())] = angleFactory.UP;
        this.directionArray[JR_index((void *)(this.directionArray), directionFactory.DOWN.getValue())] = angleFactory.DOWN;
        this.directionArray2[JR_index((void *)(this.directionArray2), directionFactory.LEFT.getValue())] = angleFactory.LEFT;
        this.directionArray2[JR_index((void *)(this.directionArray2), directionFactory.RIGHT.getValue())] = angleFactory.RIGHT;
        this.directionArray2[JR_index((void *)(this.directionArray2), directionFactory.UP.getValue())] = angleFactory.UP;
        this.directionArray2[JR_index((void *)(this.directionArray2), directionFactory.DOWN.getValue())] = angleFactory.DOWN;
      }
      return this;
   }
   virtual MathAngle getAngle(Direction direction)
   {
        return this.directionArray2[JR_index((void *)(this.directionArray2), direction.getValue())];
   }
   virtual MathAngle getFrameAngle(Direction direction)
   {
        return this.directionArray[JR_index((void *)(this.directionArray), direction.getValue())];
   }
};

DirectionUtil DirectionUtil_instance;

void DirectionUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DirectionUtil_instance = (DirectionUtil { }).jinit_DirectionUtil_0();
}

DirectionUtil DirectionUtil_getInstance()
{
        return (DirectionUtil_jclinit(), DirectionUtil_instance);
}


