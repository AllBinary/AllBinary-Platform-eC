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
import "VelocityInterfaceCompositeInterface"
import "BasicVelocityProperties"
import "BasicDecimal"
import "AxisMathVectorUtil"
import "AngleFactory"
import "AllBinaryLayer"
import "AllBinaryGameLayer"

public class BasicConstantVelocityMovement : Movement
{
public:
   BasicVelocityProperties velocityProperties;
   BasicDecimal speedBasicDecimal;
   AxisMathVectorUtil axisMathVectorUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VelocityInterfaceCompositeInterface") || Movement::jimplements(jname);
   }

   void jfields_BasicConstantVelocityMovement()
   {
    this.speedBasicDecimal = (BasicDecimal_jclinit(), BasicDecimal_ZERO_BIGDECIMAL);
    this.axisMathVectorUtil = AxisMathVectorUtil_getInstance();
   }
   BasicConstantVelocityMovement jinit_BasicConstantVelocityMovement_2(BasicDecimal basicDecimal, BasicVelocityProperties velocityProperties)
   {
      jinit_Movement_0();
      jfields_BasicConstantVelocityMovement();
      {
        this.setSpeedBasicDecimal(basicDecimal);
        this.velocityProperties = velocityProperties;
      }
      return this;
   }
   virtual void init(BasicDecimal speedBasicDecimal, int angle, int otherAngle)
   {
        AngleFactory angleFactory;
        this.speedBasicDecimal = speedBasicDecimal;
        angleFactory = AngleFactory_getInstance();
        this.velocityProperties.setVelocityWithBigDecimal(speedBasicDecimal, angleFactory.getAt(angle), angleFactory.getAt(otherAngle));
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
        jtemp1 = this.velocityProperties.getVelocityXBasicDecimalP();
        jtemp2 = this.velocityProperties.getVelocityYBasicDecimalP();
        jtemp3 = this.velocityProperties.getVelocityZBasicDecimalP();
        layer.moveDXYZ(jtemp1.getScaled(), jtemp2.getScaled(), jtemp3.getScaled());
   }
   virtual JString toString()
   {
        return this.velocityProperties.toString();
   }
   virtual void stop()
   {
        this.velocityProperties.zero();
   }
   virtual BasicVelocityProperties getVelocityProperties()
   {
        return this.velocityProperties;
   }
   virtual void setVelocityProperties(BasicVelocityProperties velocityProperties)
   {
        this.velocityProperties = velocityProperties;
   }
   virtual void setSpeedBasicDecimal(BasicDecimal speedBasicDecimal)
   {
        this.speedBasicDecimal = speedBasicDecimal;
   }
   virtual BasicDecimal getSpeedBasicDecimal()
   {
        return this.speedBasicDecimal;
   }
};


void BasicConstantVelocityMovement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


