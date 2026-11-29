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
// package org.allbinary.game.physics.velocity
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicVelocityInterface"
import "LogUtil"
import "BasicDecimal"
import "AxisMathVectorUtil"
import "DirectionUtil"
import "MathAngle"
import "Direction"
import "CommonSeps"
import "PositionStrings"
import "StringMaker"
import "StringUtil"

public class BasicVelocityProperties : JObject
{
public:
   LogUtil logUtil;
   BasicDecimal velocityXBasicDecimal;
   BasicDecimal velocityYBasicDecimal;
   BasicDecimal velocityZBasicDecimal;
   AxisMathVectorUtil axisMathVectorUtil;
   DirectionUtil directionUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BasicVelocityInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicVelocityProperties()
   {
    this.logUtil = LogUtil_getInstance();
    this.axisMathVectorUtil = AxisMathVectorUtil_getInstance();
    this.directionUtil = DirectionUtil_getInstance();
   }
   BasicVelocityProperties jinit_BasicVelocityProperties_0()
   {
      jinit_JObject_0();
      jfields_BasicVelocityProperties();
      {
        this.velocityXBasicDecimal = (BasicDecimal { }).jinit_BasicDecimal_1(0);
        this.velocityYBasicDecimal = (BasicDecimal { }).jinit_BasicDecimal_1(0);
        this.velocityZBasicDecimal = (BasicDecimal { }).jinit_BasicDecimal_1(0);
      }
      return this;
   }
   virtual void zero()
   {
        this.velocityXBasicDecimal.setint(0);
        this.velocityYBasicDecimal.setint(0);
        this.velocityZBasicDecimal.setint(0);
   }
   virtual BasicDecimal getVelocityXBasicDecimalP()
   {
        return this.velocityXBasicDecimal;
   }
   virtual BasicDecimal getVelocityYBasicDecimalP()
   {
        return this.velocityYBasicDecimal;
   }
   virtual BasicDecimal getVelocityZBasicDecimalP()
   {
        return this.velocityZBasicDecimal;
   }
   virtual void setVelocityWithBigDecimalAndDirection(BasicDecimal magnitudeBasicDecimal, Direction direction, Direction otherDirection)
   {
        MathAngle angle;
        MathAngle otherAngle;
        angle = this.directionUtil.getAngle(direction);
        otherAngle = this.directionUtil.getAngle(otherDirection);
        this.setVelocityWithBigDecimal(magnitudeBasicDecimal, angle, otherAngle);
   }
   virtual void setVelocityWithDirection(int64 magnitude, Direction direction, Direction otherDirection)
   {
        MathAngle angle;
        MathAngle otherAngle;
        angle = this.directionUtil.getAngle(direction);
        otherAngle = this.directionUtil.getAngle(otherDirection);
        this.setVelocity(magnitude, angle, otherAngle);
   }
   virtual void addVelocityWithBigDecimalAndDirection(BasicDecimal magnitudeBasicDecimal, Direction direction, Direction otherDirection)
   {
        MathAngle angle;
        MathAngle otherAngle;
        angle = this.directionUtil.getAngle(direction);
        otherAngle = this.directionUtil.getAngle(otherDirection);
        this.addVelocityWithBigDecimal(magnitudeBasicDecimal, angle, otherAngle);
   }
   virtual void addVelocityWithDirection(int64 magnitude, Direction direction, Direction otherDirection)
   {
        MathAngle angle;
        MathAngle otherAngle;
        angle = this.directionUtil.getAngle(direction);
        otherAngle = this.directionUtil.getAngle(otherDirection);
        this.addVelocity(magnitude, angle, otherAngle);
   }
   virtual void setVelocityWithBigDecimal(BasicDecimal magnitudeBasicDecimal, MathAngle angle, MathAngle otherAngle)
   {
        int64 magnitude;
        magnitude = magnitudeBasicDecimal.getUnscaled();
        this.setVelocity(magnitude, angle, otherAngle);
   }
   virtual void addVelocityWithBigDecimal(BasicDecimal magnitudeBasicDecimal, MathAngle angle, MathAngle otherAngle)
   {
        int64 magnitude;
        magnitude = magnitudeBasicDecimal.getUnscaled();
        this.addVelocity(magnitude, angle, otherAngle);
   }
   virtual void setVelocity(int64 magnitude, MathAngle angle, MathAngle otherAngle)
   {
        this.setVelocityi(magnitude, ((int) angle.getValue()), ((int) otherAngle.getValue()));
   }
   virtual void addVelocity(int64 magnitude, MathAngle angle, MathAngle otherAngle)
   {
        this.addVelocityi(magnitude, ((int) angle.getValue()), ((int) otherAngle.getValue()));
   }
   virtual void setVelocityi(int64 magnitude, int angle, int otherAngle)
   {
        int64 xVector;
        int64 yVector;
        int64 zVector;
        xVector = (this.axisMathVectorUtil.calculateX(magnitude, angle) / ((int64) this.velocityXBasicDecimal.getScaledFactorValue()));
        yVector = (this.axisMathVectorUtil.calculateY(magnitude, angle) / ((int64) this.velocityYBasicDecimal.getScaledFactorValue()));
        zVector = (this.axisMathVectorUtil.calculateZ(magnitude, otherAngle) / ((int64) this.velocityZBasicDecimal.getScaledFactorValue()));
        this.velocityXBasicDecimal.setlong(xVector);
        this.velocityYBasicDecimal.setlong(yVector);
        this.velocityZBasicDecimal.setlong(zVector);
   }
   virtual void addVelocityi(int64 magnitude, int angle, int otherAngle)
   {
        int64 xVector;
        int64 yVector;
        int64 zVector;
        xVector = (this.axisMathVectorUtil.calculateX(magnitude, angle) / ((int64) this.velocityXBasicDecimal.getScaledFactorValue()));
        yVector = (this.axisMathVectorUtil.calculateY(magnitude, angle) / ((int64) this.velocityYBasicDecimal.getScaledFactorValue()));
        zVector = (this.axisMathVectorUtil.calculateZ(magnitude, otherAngle) / ((int64) this.velocityZBasicDecimal.getScaledFactorValue()));
        this.velocityXBasicDecimal.addlong(xVector);
        this.velocityYBasicDecimal.addlong(yVector);
        this.velocityZBasicDecimal.addlong(zVector);
   }
   virtual JString toString()
   {
        CommonSeps commonSeps;
        PositionStrings positionStrings;
        StringMaker stringBuffer;
        StringUtil stringUtil;
        commonSeps = CommonSeps_getInstance();
        positionStrings = PositionStrings_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringUtil = StringUtil_getInstance();
        stringBuffer.append(JR_lit("Velocity "));
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.append(stringUtil.toString1(this.velocityXBasicDecimal));
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.append(stringUtil.toString1(this.velocityYBasicDecimal));
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.append(stringUtil.toString1(this.velocityZBasicDecimal));
        return stringBuffer.toString();
   }
};


void BasicVelocityProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


