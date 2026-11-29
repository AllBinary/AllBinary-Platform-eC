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
import "VectorRotationGenerator"
import "AngleFactory"
import "BasicArrayList"
import "GPoint"

public class PointsUtil : JObject
{
public:

   PointsUtil jinit_PointsUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual BasicArrayList doTransforms(BasicArrayList pointVector, Double angle, GPoint fulcrumPoint)
   {
      VectorRotationGenerator jtemp1;
      AngleFactory jtemp2;
        jtemp2 = AngleFactory_getInstance();
        jtemp1 = VectorRotationGenerator_getInstance();
        return jtemp1.getListAtAngle(fulcrumPoint.getX(), fulcrumPoint.getY(), pointVector, jtemp2.getAt(angle.intValue()));
   }
};

PointsUtil PointsUtil_instance;

void PointsUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PointsUtil_instance = (PointsUtil { }).jinit_PointsUtil_0();
}

PointsUtil PointsUtil_getInstance()
{
        return (PointsUtil_jclinit(), PointsUtil_instance);
}


