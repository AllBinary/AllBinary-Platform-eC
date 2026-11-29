// Generated Code Do Not Modify
// package org.allbinary.game
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BasicGameInfoFactory : JObject
{
public:
   int currentReleaseIndex;
   int currentDestroyIndex;
   int total;
   BasicGameInfoFactory jinit_BasicGameInfoFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void init(int total)
   {
        this.currentReleaseIndex = 0;
        this.currentDestroyIndex = 0;
        this.total = total;
   }
   virtual bool isPeaked()
   {
        if (this.currentDestroyIndex >= this.total) {
            return true;
        } else {
            return false;
        }
   }
   virtual int howManyLeft()
   {
        return this.total - this.currentDestroyIndex;
   }
};

BasicGameInfoFactory BasicGameInfoFactory_SINGLETON;

void BasicGameInfoFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicGameInfoFactory_SINGLETON = (BasicGameInfoFactory { }).jinit_BasicGameInfoFactory_0();
}

BasicGameInfoFactory BasicGameInfoFactory_getInstance()
{
        return (BasicGameInfoFactory_jclinit(), BasicGameInfoFactory_SINGLETON);
}


