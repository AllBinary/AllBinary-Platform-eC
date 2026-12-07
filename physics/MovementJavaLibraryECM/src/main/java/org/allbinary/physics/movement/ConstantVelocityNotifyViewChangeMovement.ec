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
// package org.allbinary.physics.movement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Movement"
import "BasicVelocityProperties"
import "BasicDecimal"
import "AxisMathVectorUtil"
import "AngleFactory"
import "AllBinaryLayer"
import "AllBinaryGameLayer"

public class ConstantVelocityNotifyViewChangeMovement : Movement
{
public:
   BasicVelocityProperties basicVelocityProperties;
   BasicDecimal speedBasicDecimal;
   AxisMathVectorUtil axisMathVectorUtil;

   void jfields_ConstantVelocityNotifyViewChangeMovement()
   {
    this.axisMathVectorUtil = AxisMathVectorUtil_getInstance();
   }
   ConstantVelocityNotifyViewChangeMovement jinit_ConstantVelocityNotifyViewChangeMovement_0()
   {
      jinit_Movement_0();
      jfields_ConstantVelocityNotifyViewChangeMovement();
      {
        this.speedBasicDecimal = (BasicDecimal_jclinit(), BasicDecimal_ZERO_BIGDECIMAL);
        this.basicVelocityProperties = (BasicVelocityProperties { }).jinit_BasicVelocityProperties_0();
      }
      return this;
   }
   virtual void init(BasicDecimal speedBasicDecimal, int angle, int otherAngle)
   {
        AngleFactory angleFactory;
        this.speedBasicDecimal = speedBasicDecimal;
        angleFactory = AngleFactory_getInstance();
        this.basicVelocityProperties.setVelocityWithBigDecimal(speedBasicDecimal, angleFactory.getAt(angle), angleFactory.getAt(otherAngle));
   }
   virtual void moveOutsideRadius(AllBinaryLayer layer, int64 radius, int angle, int otherAngle)
   {
        int scaleFactorValue;
        int xVector;
        int yVector;
        int zVector;
        scaleFactorValue = this.speedBasicDecimal.getScaledFactorValue();
        xVector = ((int) (this.axisMathVectorUtil.calculateX(radius, angle) / ((int64) scaleFactorValue)));
        yVector = ((int) (this.axisMathVectorUtil.calculateY(radius, angle) / ((int64) scaleFactorValue)));
        zVector = ((int) (this.axisMathVectorUtil.calculateZ(radius, otherAngle) / ((int64) scaleFactorValue)));
        layer.moveDXYZ(xVector, yVector, zVector);
   }
   virtual void process(AllBinaryGameLayer layer)
   {
      BasicDecimal jtemp1;
      BasicDecimal jtemp2;
      BasicDecimal jtemp3;
        int x;
        int y;
        int z;
        jtemp1 = this.basicVelocityProperties.getVelocityXBasicDecimalP();
        x = jtemp1.getScaled();
        jtemp2 = this.basicVelocityProperties.getVelocityYBasicDecimalP();
        y = jtemp2.getScaled();
        jtemp3 = this.basicVelocityProperties.getVelocityZBasicDecimalP();
        z = jtemp3.getScaled();
        layer.moveDXYZ(x, y, z);
        if (x != 0 || y != 0 || z != 0) {
            layer.onViewPositionChangeEvent();
        }
   }
   virtual void stop()
   {
        this.basicVelocityProperties.zero();
   }
};


void ConstantVelocityNotifyViewChangeMovement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


