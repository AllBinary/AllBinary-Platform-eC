// Generated Code Do Not Modify
// package org.allbinary.game.input.analog
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "AnalogLocationInput"

public class AnalogLocationInputFactory : JObject
{
public:
   BasicArrayList list;

   void jfields_AnalogLocationInputFactory()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   AnalogLocationInputFactory jinit_AnalogLocationInputFactory_0()
   {
      jinit_JObject_0();
      jfields_AnalogLocationInputFactory();
      {
      }
      return this;
   }
   virtual void addPlayer(int playerInputId)
   {
        AnalogLocationInput analogLocationInput;
        analogLocationInput = (AnalogLocationInput_jclinit(), AnalogLocationInput_NULL_ANALOG_LOCATION_INPUT);
        if (playerInputId < this.list.size()) {
            analogLocationInput = ((AnalogLocationInput)(this.list.get_(playerInputId)));
        }
        if (analogLocationInput == (AnalogLocationInput_jclinit(), AnalogLocationInput_NULL_ANALOG_LOCATION_INPUT)) {
            analogLocationInput = (AnalogLocationInput { }).jinit_AnalogLocationInput_1(playerInputId);
            this.list.add(analogLocationInput);
        }
   }
   virtual AnalogLocationInput getInstanceForPlayer(int playerInputId)
   {
        return ((AnalogLocationInput)(this.list.get_(playerInputId)));
   }
   virtual BasicArrayList getList()
   {
        return this.list;
   }
};

AnalogLocationInputFactory AnalogLocationInputFactory_instance;

void AnalogLocationInputFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AnalogLocationInputFactory_instance = (AnalogLocationInputFactory { }).jinit_AnalogLocationInputFactory_0();
}

AnalogLocationInputFactory AnalogLocationInputFactory_getInstance()
{
        return (AnalogLocationInputFactory_jclinit(), AnalogLocationInputFactory_instance);
}


