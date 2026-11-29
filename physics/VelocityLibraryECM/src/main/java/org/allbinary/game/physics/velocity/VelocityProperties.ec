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
import "BasicVelocityProperties"
import "VelocityInterface"

public class VelocityProperties : BasicVelocityProperties
{
public:
   int maxForwardVelocity;
   int maxReverseVelocity;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VelocityInterface") || !strcmp(jname, "BasicVelocityInterface") || BasicVelocityProperties::jimplements(jname);
   }
   VelocityProperties jinit_VelocityProperties_2(int maxForwardVelocity, int maxReverseVelocity)
   {
      jinit_BasicVelocityProperties_0();
      {
        this.setMaxForwardVelocity(maxForwardVelocity);
        this.setMaxReverseVelocity(maxReverseVelocity);
      }
      return this;
   }
   virtual int getMaxForwardVelocity()
   {
        return this.maxForwardVelocity;
   }
   virtual void setMaxForwardVelocity(int maxForwardVelocity)
   {
        this.maxForwardVelocity = maxForwardVelocity;
   }
   virtual int getMaxReverseVelocity()
   {
        return this.maxReverseVelocity;
   }
   virtual void setMaxReverseVelocity(int maxReverseVelocity)
   {
        this.maxReverseVelocity = maxReverseVelocity;
   }
   virtual void limitMaxXYForwardVelocity()
   {
        this.limitMaxXYVelocity(this.getMaxForwardVelocity());
   }
   virtual void limitMaxXYReverseVelocity()
   {
        this.limitMaxXYVelocity(this.getMaxReverseVelocity());
   }
   virtual void limitMaxYForwardVelocity()
   {
        this.limitMaxYVelocity(this.getMaxForwardVelocity());
   }
   virtual void limitMaxYReverseVelocity()
   {
        this.limitMaxYVelocity(this.getMaxReverseVelocity());
   }
   virtual void limitMaxXForwardVelocity()
   {
        this.limitMaxXVelocity(this.getMaxForwardVelocity());
   }
   virtual void limitMaxXReverseVelocity()
   {
        this.limitMaxXVelocity(this.getMaxReverseVelocity());
   }
   virtual bool isOverXYMaxForwardVelocity()
   {
        return this.isOverXYMaxVelocity(this.getMaxForwardVelocity());
   }
   virtual bool isOverXYMaxReverseVelocity()
   {
        return this.isOverXYMaxVelocity(this.getMaxReverseVelocity());
   }
   virtual void limitXYToForwardAndReverseMaxVelocity()
   {
        this.limitMaxXYForwardVelocity();
        this.limitMaxXYReverseVelocity();
   }
   virtual void limitMaxXYVelocity(int maxVelocity)
   {
        this.limitMaxXVelocity(maxVelocity);
        this.limitMaxYVelocity(maxVelocity);
   }
   virtual void limitMaxPositiveYVelocity(int maxVelocity)
   {
        if (this.velocityYBasicDecimal.getUnscaled() > ((int64) maxVelocity)) {
            this.velocityYBasicDecimal.setint(maxVelocity);
        }
   }
   virtual void limitMaxNegativeYVelocity(int maxVelocity)
   {
        if (this.velocityYBasicDecimal.getUnscaled() < ((int64) (-maxVelocity))) {
            this.velocityYBasicDecimal.setint(-maxVelocity);
        }
   }
   virtual void limitMaxYVelocity(int maxVelocity)
   {
        this.limitMaxPositiveYVelocity(maxVelocity);
        this.limitMaxNegativeYVelocity(maxVelocity);
   }
   virtual void limitMaxXVelocity(int maxVelocity)
   {
        if (this.velocityXBasicDecimal.getUnscaled() > ((int64) maxVelocity)) {
            this.velocityXBasicDecimal.setint(maxVelocity);
        }
        if (this.velocityXBasicDecimal.getUnscaled() < ((int64) (-maxVelocity))) {
            this.velocityXBasicDecimal.setint(-maxVelocity);
        }
   }
   virtual bool isOverXYMaxVelocity(int maxVelocity)
   {
        if (this.velocityXBasicDecimal.getUnscaled() > ((int64) maxVelocity)) {
            return true;
        }
        if (this.velocityXBasicDecimal.getUnscaled() < ((int64) (-maxVelocity))) {
            return true;
        }
        if (this.velocityYBasicDecimal.getUnscaled() > ((int64) maxVelocity)) {
            return true;
        }
        if (this.velocityYBasicDecimal.getUnscaled() < ((int64) (-maxVelocity))) {
            return true;
        }
        return false;
   }
   virtual void setVelocityi(int64 magnitude, int angle, int otherAngle)
   {
        BasicVelocityProperties::setVelocityi(magnitude, angle, otherAngle);
        this.limitXYToForwardAndReverseMaxVelocity();
   }
   virtual void addVelocityi(int64 magnitude, int angle, int otherAngle)
   {
        BasicVelocityProperties::addVelocityi(magnitude, angle, otherAngle);
        this.limitXYToForwardAndReverseMaxVelocity();
   }
};

VelocityProperties VelocityProperties_NULL_VELOCITY_PROPERTIES;

void VelocityProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VelocityProperties_NULL_VELOCITY_PROPERTIES = (VelocityProperties { }).jinit_VelocityProperties_2(0, 0);
}


