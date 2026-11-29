// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CollisionProcessor"
import "AllBinaryLayer"

public class Collision2DProcessor : CollisionProcessor
{
public:

   Collision2DProcessor jinit_Collision2DProcessor_0()
   {
      jinit_CollisionProcessor_0();
      return this;
   }
   virtual bool isCollision(AllBinaryLayer myLayer, AllBinaryLayer myLayer2)
   {
        if (myLayer2.getXP() >= myLayer.getX2() || myLayer2.getYP() >= myLayer.getY2() || myLayer2.getX2() <= myLayer.getXP() || myLayer2.getY2() <= myLayer.getYP()) {
            return false;
        } else {
            return true;
        }
   }
};


void Collision2DProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


