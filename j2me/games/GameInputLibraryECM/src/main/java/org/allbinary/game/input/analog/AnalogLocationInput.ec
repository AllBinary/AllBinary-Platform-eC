// Generated Code Do Not Modify
// package org.allbinary.game.input.analog
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CustomGPoint"

public class AnalogLocationInput : JObject
{
public:
   int playerId;
   CustomGPoint customGPoint;
   int rz;
   int rightTrigger;
   int leftTrigger;
   AnalogLocationInput jinit_AnalogLocationInput_1(int playerId)
   {
      jinit_JObject_0();
      {
        this.playerId = playerId;
        this.customGPoint = (CustomGPoint { }).jinit_CustomGPoint_3(0, 0, 0);
      }
      return this;
   }
   virtual int getPlayerId()
   {
        return this.playerId;
   }
   virtual CustomGPoint getCustomGPoint()
   {
        return this.customGPoint;
   }
   virtual int getRz()
   {
        return this.rz;
   }
   virtual void setRz(int rz)
   {
        this.rz = rz;
   }
   virtual int getRightTrigger()
   {
        return this.rightTrigger;
   }
   virtual void setRightTrigger(int rightTrigger)
   {
        this.rightTrigger = rightTrigger;
   }
   virtual int getLeftTrigger()
   {
        return this.leftTrigger;
   }
   virtual void setLeftTrigger(int leftTrigger)
   {
        this.leftTrigger = leftTrigger;
   }
};

AnalogLocationInput AnalogLocationInput_NULL_ANALOG_LOCATION_INPUT;

void AnalogLocationInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AnalogLocationInput_NULL_ANALOG_LOCATION_INPUT = (AnalogLocationInput { }).jinit_AnalogLocationInput_1(-1);
}


