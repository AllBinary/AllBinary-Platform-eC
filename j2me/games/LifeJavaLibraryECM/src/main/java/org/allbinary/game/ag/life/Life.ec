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
// package org.allbinary.game.ag.life
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LifeInterface"

public class Life : JObject
{
public:
   short lives;
   short startLives;
   short maxlives;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LifeInterface") || JObject::jimplements(jname);
   }
   Life jinit_Life_2(short lives, short maxlives)
   {
      jinit_JObject_0();
      {
        this.maxlives = maxlives;
        if (lives > this.maxlives) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("To Many Lives")));
        }
        this.lives = lives;
        this.startLives = lives;
      }
      return this;
   }
   virtual short get_()
   {
        return this.lives;
   }
   virtual void set_(short lives)
   {
        this.lives = lives;
   }
   virtual void reset()
   {
        this.lives = this.startLives;
   }
   virtual void add(short lives)
   {
        if (!this.reachedLimit()) {
            if (this.lives + lives <= ((int) this.getMaxlives())) {
                this.lives = ((short) (this.lives + lives));
            } else {
                this.lives = this.getMaxlives();
            }
        }
   }
   virtual bool isAlive()
   {
        if (((int) this.lives) <= 0) {
            return false;
        } else {
            return true;
        }
   }
   virtual short getMaxlives()
   {
        return this.maxlives;
   }
   bool reachedLimit()
   {
        if (this.lives > this.maxlives || ((int) this.lives) < 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual void deaths(short lives)
   {
        if (!this.reachedLimit()) {
            if (this.lives - lives >= 0) {
                this.lives = ((short) (this.lives - lives));
            } else {
                this.lives = 0;
            }
        }
   }
   virtual short getStartLives()
   {
        return this.startLives;
   }
   virtual void setStartLives(short startLives)
   {
        this.startLives = startLives;
   }
};

Life Life_NO_LIFE;

void Life_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Life_NO_LIFE = Life_createLife();
}

Life Life_createLife()
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { Life jreturnValue = (Life { }).jinit_Life_2(((short) 0), ((short) 0)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


