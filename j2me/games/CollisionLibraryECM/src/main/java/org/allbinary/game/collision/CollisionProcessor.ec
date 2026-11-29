// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayer"

public class CollisionProcessor : JObject
{
public:

   CollisionProcessor jinit_CollisionProcessor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual bool isCollision(AllBinaryLayer myLayer, AllBinaryLayer myLayer2)
   {
        return false;
   }
};


void CollisionProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


