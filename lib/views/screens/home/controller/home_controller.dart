import 'dart:developer';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mental_h_app/utils/app_images.dart';
import 'package:mental_h_app/utils/app_strings.dart';
import 'package:mental_h_app/views/custom_widgets/custom_snackbar.dart';

import '../../../../services/day_services.dart';
import '../../../../services/goal_services.dart';
import '../../bottom_navbar/controller/bottom_navbar_controller.dart';

class HomeController extends GetxController {
  Map<String, String> getQuoteOfTheDay() {
    final int dayOfYear = int.parse(DateFormat('D').format(DateTime.now()));
    final int quoteIndex = dayOfYear % quotes.length;
    return quotes[quoteIndex];
  }

  final List<Map<String, String>> quotes = [
    {'quote': '"A person who never made a mistake never tried anything new."'},
    {'quote': '"Act as if what you do makes a difference. It does." '},
    {
      'quote':
          '"Be curious, be bold, and never stop exploring the possibilities!"'
    },
    {'quote': '"Be fearless in the pursuit of what sets your soul on fire!"'},
    {
      'quote':
          '"Be like a pineapple: stand tall, wear a crown, and be sweet on the inside!"'
    },
    {
      'quote':
          '"Be like a sunflower—always turn your face to the light and bloom!"'
    },
    {
      'quote':
          '"Be like a tree: stand tall, stay rooted, and reach for the sky!"'
    },
    {'quote': '"Be the change you wish to see in the world." '},
    {
      'quote':
          '"Be the change you wish to see in the world—start with one small act of kindness!"'
    },
    {'quote': '"Be the energy you want to attract—positivity is contagious!"'},
    {'quote': '"Be the hero of your own story; you’ve got the cape already!"'},
    {
      'quote':
          '"Be the kind of person you’d want to meet—shining and full of kindness!"'
    },
    {'quote': '"Be the light that shines in someone else\'s darkness!"'},
    {
      'quote':
          '"Be the reason someone believes in the goodness of people today."'
    },
    {
      'quote':
          '"Be the reason someone smiles today; it costs nothing but means everything!"'
    },
    {
      'quote':
          '"Be the reason someone smiles today—unless they’re in the middle of eating, then just let them enjoy!"'
    },
    {'quote': '"Be yourself; everyone else is already taken." '},
    {
      'quote':
          '"Believe in the magic within you; it’s stronger than you realize!"'
    },
    {
      'quote':
          '"Believe in your dreams, even if others don’t; you know your potential!"'
    },
    {
      'quote': '"Celebrate every victory, no matter how small; they all count!"'
    },
    {'quote': '"Change your thoughts and you change your world." '},
    {
      'quote':
          '"Chase your dreams like they’re a runaway train—don’t let them pass you by!"'
    },
    {
      'quote':
          '"Chase your dreams like you’re chasing the ice cream truck on a hot summer day!"'
    },
    {
      'quote':
          '"Dare to be different; the world needs more of your unique perspective!"'
    },
    {
      'quote':
          '"Do not go where the path may lead, go instead where there is no path and leave a trail." '
    },
    {'quote': '"Do what you can, with what you have, where you are." '},
    {
      'quote':
          '"Don’t be afraid to fall; each stumble teaches you how to stand tall!"'
    },
    {
      'quote':
          '"Don’t be afraid to rewrite your story. It’s never too late to change the plot."'
    },
    {
      'quote':
          '"Don’t be afraid to stand out; the world needs your unique spark!"'
    },
    {'quote': '"Don’t be afraid to take up space; you deserve to be here!"'},
    {'quote': '"Don’t count the days—make the days count!"'},
    {'quote': '"Don’t cry because it’s over, smile because it happened." '},
    {'quote': '"Don’t let a bad day make you think you have a bad life."'},
    {
      'quote':
          '"Don’t let anyone dim your sparkle, even if they’re allergic to glitter."'
    },
    {'quote': '"Don’t let anyone dim your sparkle; you were born to shine!"'},
    {'quote': '"Don’t let comparison steal the joy of your own journey."'},
    {'quote': '"Don’t let one rough day make you forget how far you’ve come."'},
    {
      'quote':
          '"Don’t let the fear of striking out keep you from playing the game."'
    },
    {
      'quote':
          '"Don’t stress about having it all figured out. Even Google doesn’t know everything."'
    },
    {
      'quote':
          '"Don’t wait for perfect conditions to start. Just start, and make the conditions perfect."'
    },
    {
      'quote': '"Don’t wait for the storm to pass; learn to dance in the rain!"'
    },
    {
      'quote':
          '"Don’t worry if your life feels like a mess; even a beautiful painting starts with a chaotic brushstroke!"'
    },
    {'quote': '"Don\'t count the days; make the days count." '},
    {'quote': '"Doubt kills more dreams than failure ever will."'},
    {'quote': '"Dream big and dare to fail." '},
    {'quote': '"Dream big, and don’t forget to pack your sense of adventure!"'},
    {
      'quote':
          '"Dream big, but don’t forget to keep snacks in your backpack—fuel for the journey is essential!"'
    },
    {'quote': '"Dream big, but don’t forget to set your alarm for reality!"'},
    {
      'quote':
          '"Dream like a kid, plan like an adult, and take action like a boss!"'
    },
    {'quote': '"Dreams are just reality waiting for an upgrade.”'},
    {'quote': '"Embrace the awkward. It’s what makes you memorable."'},
    {
      'quote':
          '"Embrace the glorious mess that you are; it’s what makes you authentic!"'
    },
    {
      'quote':
          '"Embrace the weirdness. Normal is overrated and honestly, kind of boring."'
    },
    {
      'quote': '"Embrace your quirks—they\'re what make you fabulously unique!"'
    },
    {'quote': '"Embrace your weirdness; it’s what makes you unforgettable!"'},
    {'quote': '"Even if the road gets tough, your resilience is tougher."'},
    {'quote': '"Even if today feels hard, tomorrow is a chance to try again."'},
    {
      'quote':
          '"Even if today’s tough, tomorrow could be the plot twist you’re waiting for."'
    },
    {
      'quote':
          '"Even on the days you feel small, you’re still making a big impact."'
    },
    {'quote': '"Even setbacks are a part of your comeback story. Keep going."'},
    {'quote': '"Even stars need darkness to shine. Your time is coming."'},
    {'quote': '"Even superheroes need rest. Don’t forget to recharge."'},
    {
      'quote':
          '"Even the best maps won’t show you the view from the top. Keep climbing."'
    },
    {
      'quote':
          '"Even the stars don’t shine all the time. It doesn’t make them any less bright."'
    },
    {
      'quote':
          '"Even the tallest trees started as tiny seeds—grow at your own pace!"'
    },
    {
      'quote':
          '"Even when it feels like you’re stuck, you’re still moving forward."'
    },
    {
      'quote':
          '"Even when things seem off track, just remember that detours sometimes have the best scenery."'
    },
    {
      'quote':
          '"Even Wi-Fi signals have bad days. Don’t let one rough patch make you disconnect."'
    },
    {'quote': '"Even your small steps add up over time. Keep moving forward."'},
    {
      'quote':
          '"Every challenge is a chance to learn something new. Embrace it."'
    },
    {
      'quote':
          '"Every day is a new beginning—take a deep breath and start again!"'
    },
    {
      'quote':
          '"Every day is a new chance to level up your game—let’s do this!"'
    },
    {
      'quote':
          '"Every day is a new opportunity to take a step toward your dreams."'
    },
    {'quote': '"Every day is a new opportunity to write your own adventure!"'},
    {
      'quote':
          '"Every day may not be good, but there’s something good in every day." '
    },
    {
      'quote':
          '"Every drop in the bucket insists it’s just following the crowd.”'
    },
    {
      'quote':
          '"Every failure is just a stepping stone on the path to success!"'
    },
    {
      'quote':
          '"Every great achievement starts with the decision to try—so take that first step!"'
    },
    {'quote': '"Every great dream begins with a dreamer." '},
    {
      'quote':
          '"Every little step you take is one closer to your goals. Keep going."'
    },
    {'quote': '"Every man dies, but not every man really lives." '},
    {'quote': '"Every moment is a fresh beginning." '},
    {
      'quote': '"Every setback is a setup for a comeback—keep pushing forward!"'
    },
    {'quote': '"Every setback is just a plot twist setting up your comeback."'},
    {
      'quote':
          '"Every setback is just a setup for a great comeback—so get ready to shine!"'
    },
    {
      'quote':
          '"Every small step you take adds up to a giant leap toward your dreams!"'
    },
    {'quote': '"Everything you can imagine is real." '},
    {'quote': '"Everything you’ve ever wanted is on the other side of fear." '},
    {'quote': '"Experience is simply the name we give to our mistakes.”'},
    {
      'quote':
          '"Feeling like you’re barely holding it together? Same, but hey, duct tape works wonders."'
    },
    {'quote': '"Find joy in the ordinary; it’s where the magic often hides!"'},
    {'quote': '"Find your passion and let it fuel your journey!"'},
    {
      'quote':
          '"Happiness is not something ready-made. It comes from your own actions." '
    },
    {'quote': '"Hindsight is 20/20, but foresight is just wishful thinking.”'},
    {
      'quote':
          '"If at first you don’t succeed, just remember: donuts were once considered a failed attempt at making bagels."'
    },
    {
      'quote':
          '"If at first you don’t succeed, redefine success and try again!"'
    },
    {
      'quote':
          '"If at first you don’t succeed, you’re probably learning something important."'
    },
    {
      'quote':
          '"If life feels like a maze, remember: even dead ends teach you something."'
    },
    {
      'quote':
          '"If life feels like a rollercoaster, at least scream like you’re having the time of your life."'
    },
    {
      'quote':
          '"If life gives you lemons, just add some sugar and make a killer lemonade stand!"'
    },
    {'quote': '"If life’s a game, you’re already winning just by showing up."'},
    {
      'quote':
          '"If Plan A doesn’t work, there are 25 other letters. Keep going."'
    },
    {
      'quote':
          '"If things aren’t going your way, take a detour. You might end up somewhere even better."'
    },
    {'quote': '"If you can dream it, you can do it—so start dreaming!"'},
    {'quote': '"If you can’t find the sunshine, be the sunshine!"'},
    {
      'quote':
          '"If you don’t like something, change it. If you can’t change it, change your attitude." '
    },
    {
      'quote':
          '"If you ever feel like you\'re in a rut, just remember: even roads need a little pothole action sometimes."'
    },
    {
      'quote':
          '"If you feel like you’re falling, remember—sometimes, you’re just learning how to fly."'
    },
    {
      'quote':
          '"If you stumble, make it part of your dance routine—keep grooving!"'
    },
    {'quote': '"If you trip, just get back up. You’re still moving forward."'},
    {'quote': '"If you want to be happy, be." '},
    {'quote': '"If you want to lift yourself up, lift up someone else." '},
    {
      'quote':
          '"If you want to live a happy life, tie it to a goal, not to people or things." '
    },
    {
      'quote':
          '"If you want to make a difference, start by being the difference!"'
    },
    {
      'quote':
          '"If you’re feeling stuck, just remember: even a slingshot pulls back before it launches forward."'
    },
    {
      'quote':
          '"If you’re going to make mistakes, make them while you’re reaching for the stars!"'
    },
    {
      'quote':
          '"If you’re stumbling through, just remember: even baby giraffes look awkward before they start running."'
    },
    {'quote': '"In a sea of opinions, facts are often lost at sea.”'},
    {
      'quote':
          '"In order to carry a positive action, we must develop here a positive vision."'
    },
    {
      'quote':
          '"In the game of life, sometimes you have to change your strategy to win!"'
    },
    {'quote': '"In the middle of every difficulty lies opportunity." '},
    {
      'quote':
          '"In three words I can sum up everything I’ve learned about life: it goes on." '
    },
    {
      'quote':
          '"It does not matter how slowly you go as long as you do not stop." '
    },
    {
      'quote':
          '"It is our choices, Harry, that show what we truly are, far more than our abilities." '
    },
    {
      'quote':
          '"It matters not what someone is born, but what they grow to be." '
    },
    {'quote': '"It’s a beautiful day, don’t let it get away." '},
    {
      'quote':
          '"It’s not about how hard you hit; it’s about how hard you can get hit and keep moving forward." '
    },
    {
      'quote':
          '"It’s not what happens to you, but how you react to it that matters." '
    },
    {'quote': '"It’s not what you look at that matters, it’s what you see."'},
    {
      'quote':
          '"It’s not whether you get knocked down; it’s whether you get up."'
    },
    {
      'quote':
          '"It’s okay if the path isn’t clear. Sometimes the detours are where you find the best views."'
    },
    {
      'quote':
          '"It’s okay if the path isn’t clear. Sometimes you have to make your own."'
    },
    {
      'quote':
          '"It’s okay if you don’t have it all together. Most people are just winging it anyway."'
    },
    {
      'quote':
          '"It’s okay if you don’t know what you’re doing. Nobody really does—they just hide it better."'
    },
    {
      'quote':
          '"It’s okay if your life looks like a doodle instead of a masterpiece."'
    },
    {
      'quote':
          '"It’s okay to be a work in progress. Even the Mona Lisa took time to get finished."'
    },
    {'quote': '"It’s okay to change direction. It’s your journey, after all."'},
    {
      'quote':
          '"It’s okay to grow at your own pace. Flowers bloom at different times."'
    },
    {
      'quote':
          '"It’s okay to have doubts. Courage isn’t about not being afraid—it’s about doing it anyway."'
    },
    {
      'quote':
          '"It’s okay to make mistakes—they’re proof you’re trying something new."'
    },
    {
      'quote':
          '"It’s okay to not have all the answers—just keep asking the right questions!"'
    },
    {
      'quote':
          '"It’s okay to pause and catch your breath. Even superheroes need a break."'
    },
    {
      'quote':
          '"It’s okay to stumble. That’s how you learn to walk in your own unique way."'
    },
    {'quote': '"It’s okay to stumble. What matters is how you get back up."'},
    {
      'quote':
          '"It’s okay to take a break. Even the strongest need to recharge."'
    },
    {
      'quote':
          '"It’s only after you’ve stepped outside your comfort zone that you begin to change, grow, and transform."'
    },
    {
      'quote':
          '"It’s the possibility of having a dream come true that makes life interesting." '
    },
    {
      'quote':
          '"Just because you find a large amount of happiness in your life doesn’t mean you can’t feel sad." '
    },
    {
      'quote':
          '"Just because you’re a work in progress doesn’t mean you’re not already amazing!"'
    },
    {'quote': '"Just keep swimming." '},
    {
      'quote':
          '"Just like a book, your life has many chapters—make each one a page-turner!"'
    },
    {
      'quote':
          '"Just like a butterfly, you’ll emerge stronger and more beautiful from your cocoon!"'
    },
    {
      'quote':
          '"Just like a caterpillar becomes a butterfly, you have the power to transform!"'
    },
    {'quote': '"Keep climbing; the view from the top is always worth it!"'},
    {'quote': '"Keep going. The world needs your kind of awesome."'},
    {
      'quote':
          '"Keep going. You’re stronger than the things that try to hold you back."'
    },
    {
      'quote':
          '"Keep pushing your limits; you’ll surprise yourself with what you can achieve!"'
    },
    {'quote': '"Keep showing up for yourself. You deserve your own support."'},
    {'quote': '"Keep your eyes on the stars and your feet on the ground!"'},
    {
      'quote':
          '"Keep your face always toward the sunshine, and shadows will fall behind you."'
    },
    {'quote': '"Let go of what’s gone; be grateful for what remains!"'},
    {
      'quote':
          '"Let your dreams be bigger than your fears and your actions louder than your words!"'
    },
    {'quote': '"Let your dreams be your wings; fly high and never look back!"'},
    {
      'quote':
          '"Life can only be understood backwards; but it must be lived forwards."'
    },
    {
      'quote':
          '"Life doesn’t come with a manual, but that’s okay—you’re writing your own."'
    },
    {
      'quote':
          '"Life is 10% what happens to you and 90% how you react to it—so let’s try to react with pizza."'
    },
    {
      'quote':
          '"Life is a canvas, and you’re the artist. Paint it however you like!"'
    },
    {'quote': '"Life is a daring adventure or nothing at all." '},
    {
      'quote':
          '"Life is a garden; dig it, plant your seeds, and watch them grow!"'
    },
    {
      'quote':
          '"Life is a journey, not a race—take your time and enjoy the ride!"'
    },
    {
      'quote':
          '"Life is a party, so wear your favorite outfit and dance like nobody’s watching!"'
    },
    {'quote': '"Life is a question and how we live it is our answer." '},
    {
      'quote':
          '"Life is about creating and living experiences that are worth sharing!"'
    },
    {'quote': '"Life is about making an impact, not making an income."'},
    {
      'quote':
          '"Life is an adventure; make sure to explore every twist and turn!"'
    },
    {
      'quote':
          '"Life is full of choices—choose joy, choose laughter, and choose to be you!"'
    },
    {
      'quote':
          '"Life is just a series of plot twists—enjoy the ride, even if you don’t know where it’s going."'
    },
    {
      'quote':
          '"Life is like a camera: focus on the good times, develop from the negatives!"'
    },
    {
      'quote':
          '"Life is like a camera: focus on what’s important, capture the good times, and if things don’t work out, take another shot!"'
    },
    {'quote': '"Life is like a pizza; even the bad slices have good moments!"'},
    {
      'quote':
          '"Life is like a playlist—sometimes you have to skip a few tracks to get to the good stuff."'
    },
    {
      'quote':
          '"Life is like riding a bicycle; to keep your balance, you must keep moving!"'
    },
    {
      'quote':
          '"Life is not about finding yourself. Life is about creating yourself." '
    },
    {
      'quote':
          '"Life is not about waiting for the storm to pass but learning to dance in the rain." '
    },
    {
      'quote':
          '"Life is not measured by the number of breaths we take, but by the moments that take our breath away." '
    },
    {
      'quote':
          '"Life is really simple, but we insist on making it complicated." '
    },
    {'quote': '"Life is too important to be taken seriously." '},
    {
      'quote':
          '"Life is too short to take seriously. Unless you’re eating pizza—then, it’s a serious business."'
    },
    {'quote': '"Life is what happens when you’re busy making other plans." '},
    {
      'quote':
          '"Life is your playground—make sure to have fun while you’re at it!"'
    },
    {
      'quote':
          '"Life isn’t about finding yourself. Life is about creating yourself." '
    },
    {
      'quote':
          '"Life may be messy, but you can always find beauty in the chaos!"'
    },
    {
      'quote':
          '"Life may not be perfect, but your attitude can be—choose positivity!"'
    },
    {'quote': '"Life might be bumpy, but that’s what makes the ride fun."'},
    {
      'quote':
          '"Life might be messy, but some of the best things are. Like pizza."'
    },
    {
      'quote':
          '"Life might feel like a mess, but even a mess can turn into a masterpiece. Embrace the chaos."'
    },
    {
      'quote':
          '"Life’s a glitchy video game. You’re just leveling up, even if it feels like you’re stuck in a loading screen."'
    },
    {'quote': '"Life’s a little messy, but that’s where the magic happens."'},
    {
      'quote':
          '"Life’s a mess, but so is every great adventure. Embrace the chaos."'
    },
    {
      'quote':
          '"Life’s a rollercoaster. Throw your hands up and scream if you need to, but don’t forget to enjoy the ride."'
    },
    {'quote': '"Life’s a rollercoaster—hold on tight and enjoy the ride!"'},
    {'quote': '"Life’s too short to stress about being perfect. Just be you."'},
    {'quote': '"Make today so awesome that yesterday gets jealous!"'},
    {
      'quote':
          '"Make your life a story worth telling; don’t be afraid to be the hero!"'
    },
    {
      'quote':
          '"Mistakes are proof that you’re trying—like that time you tried to bake cookies and made a kitchen science experiment instead!"'
    },
    {
      'quote':
          '"No matter what people tell you, words and ideas can change the world." '
    },
    {'quote': '"No one can make you feel inferior without your consent." '},
    {'quote': '"No snowflake feels responsible in an avalanche."'},
    {'quote': '"Nothing is impossible, the word itself says ‘I’m possible’!"'},
    {'quote': '"Procrastination is the art of keeping up with yesterday.”'},
    {'quote': '"Reality is often just a polite version of a lie.”'},
    {
      'quote':
          '"Remember, even diamonds are just lumps of coal that have taken a hit from life’s pressure—so shine on!"'
    },
    {
      'quote':
          '"Remember, even rain can’t ruin your parade if you bring your own sunshine."'
    },
    {
      'quote':
          '"Remember, even the best superheroes had to start somewhere—usually with a really awkward origin story."'
    },
    {
      'quote':
          '"Remember, every superhero started out as just a regular person figuring it out."'
    },
    {'quote': '"Remember, the best view comes after the hardest climb!"'},
    {
      'quote':
          '"Remember, you’re not just a drop in the ocean; you’re the entire ocean in a drop!"'
    },
    {
      'quote':
          '"Remember, your awkward moments are just character development in the making."'
    },
    {'quote': '"Some days you win, some days you learn. Both are valuable."'},
    {
      'quote':
          '"Some days you’re a warrior, other days you’re just surviving. Both are valid."'
    },
    {
      'quote':
          '"Some days you’re the main character, other days you’re just trying not to trip over the plot. Both are part of the adventure."'
    },
    {
      'quote':
          '"Some days you’re the superhero, other days you’re just trying to find your cape. Both are okay."'
    },
    {
      'quote':
          '"Sometimes life feels like a bad hair day, but trust me, you’re still rocking it."'
    },
    {
      'quote':
          '"Sometimes the bravest thing you can do is keep going when it’s hard."'
    },
    {
      'quote':
          '"Sometimes the questions are complicated and the answers are simple." '
    },
    {
      'quote':
          '"Sometimes you have to take a few steps back to see the bigger picture."'
    },
    {
      'quote':
          '"Sometimes you have to take a leap of faith first. The trust part comes later." '
    },
    {
      'quote':
          '"Sometimes you will never know the value of a moment until it becomes a memory." '
    },
    {
      'quote':
          '"Sometimes you’re the main character, sometimes you’re comic relief. Both are essential to the plot."'
    },
    {
      'quote':
          '"Stay curious; the world is full of wonders waiting for you to discover!"'
    },
    {'quote': '"Stay hungry for knowledge, and never stop learning!"'},
    {'quote': '"Stay true to yourself; the world needs your authentic voice!"'},
    {'quote': '"Stay wild, stay curious, and never stop asking questions!"'},
    {
      'quote':
          '"Success doesn’t have to be grand—it can start with small victories."'
    },
    {
      'quote':
          '"Success doesn’t have to be loud. Sometimes it’s quietly pushing through the hard days."'
    },
    {
      'quote':
          '"Success is a journey, not a destination—enjoy every twist and turn!"'
    },
    {
      'quote':
          '"Success is about progress, not perfection. Celebrate the little wins."'
    },
    {'quote': '"Success is about the journey, not just the destination."'},
    {'quote': '"Success is how high you bounce when you hit bottom." '},
    {
      'quote':
          '"Success is less about speed and more about direction. Keep moving forward."'
    },
    {
      'quote':
          '"Success is like Wi-Fi; you can\'t see it but you know it\'s there."'
    },
    {
      'quote':
          '"Success is not about how much money you make; it’s about the difference you make in people’s lives." '
    },
    {
      'quote':
          '"Success is not final, failure is not fatal: It is the courage to continue that counts." '
    },
    {
      'quote':
          '"Success is not how high you have climbed, but how you make a positive difference to the world." '
    },
    {'quote': '"Success is not in what you have, but who you are."'},
    {
      'quote':
          '"Success is not the absence of failure; it’s the persistence through failure." '
    },
    {
      'quote':
          '"Success is not the key to happiness. Happiness is the key to success." '
    },
    {
      'quote':
          '"Success is stumbling from failure to failure with no loss of enthusiasm." '
    },
    {
      'quote':
          '"Success is walking from failure to failure with no loss of enthusiasm." '
    },
    {
      'quote':
          '"Success isn’t about being the best; it’s about being your best!"'
    },
    {
      'quote':
          '"Success isn’t about never failing; it’s about bouncing back every time you do."'
    },
    {
      'quote':
          '"Success isn’t about never falling down; it’s about always getting back up."'
    },
    {
      'quote':
          '"Success isn’t always a straight line. It’s more like a doodle that loops around a lot."'
    },
    {
      'quote':
          '"Success isn’t final; failure isn’t fatal—keep going until you find your groove!"'
    },
    {
      'quote':
          '"Success usually comes to those who are too busy to be looking for it." '
    },
    {
      'quote':
          '"Sure, life’s a bit of a circus, but you’re the star of the show—so might as well own it."'
    },
    {
      'quote':
          '"Take the leap of faith; you never know what amazing things await you!"'
    },
    {
      'quote':
          '"The best and most beautiful things in the world cannot be seen or even heard, but must be felt with the heart." '
    },
    {
      'quote':
          '"The best stories come from the wildest journeys, so embrace the ride."'
    },
    {
      'quote':
          '"The best way to find yourself is to lose yourself in the service of others." '
    },
    {'quote': '"The best way to predict your future is to create it." '},
    {'quote': '"The bigger the ego, the smaller the impact.”'},
    {
      'quote':
          '"The biggest adventure you can take is to live the life of your dreams."'
    },
    {
      'quote':
          '"The future belongs to those who believe in the beauty of their dreams."'
    },
    {
      'quote':
          '"The future may seem blurry, but that just means there’s room for you to color it in however you like."'
    },
    {'quote': '"The journey of a thousand miles begins with one step." '},
    {'quote': '"The mind is everything. What you think, you become."'},
    {
      'quote':
          '"The more you celebrate your life, the more there is to celebrate!"'
    },
    {
      'quote':
          '"The only bad workout is the one that didn’t happen—so lace up and get moving!"'
    },
    {'quote': '"The only impossible journey is the one you never begin." '},
    {
      'quote':
          '"The only limit to our realization of tomorrow is our doubts of today."'
    },
    {
      'quote':
          '"The only limits you have are the ones you set for yourself—break free!"'
    },
    {
      'quote':
          '"The only real mistake is the one from which we learn nothing." '
    },
    {
      'quote':
          '"The only thing standing between you and your dreams is a little bit of courage."'
    },
    {
      'quote':
          '"The only thing standing between you and your goal is the story you keep telling yourself." '
    },
    {
      'quote': '"The only way out of the labyrinth of suffering is to forgive."'
    },
    {
      'quote':
          '"The only way to achieve the impossible is to believe it is possible."'
    },
    {'quote': '"The only way to do great work is to love what you do." '},
    {
      'quote':
          '"The only way to make sense out of change is to plunge into it, move with it, and join the dance." '
    },
    {
      'quote':
          '"The path to success is rarely straight. It’s more like a squiggly doodle."'
    },
    {
      'quote':
          '"The road might be bumpy, but that doesn’t mean you’re off track."'
    },
    {
      'quote':
          '"The road to success is dotted with many tempting parking spaces—keep driving!"'
    },
    {
      'quote':
          '"The world is a big canvas; make sure your brushstrokes are bold and colorful!"'
    },
    {
      'quote':
          '"The world is full of obstacles, but you’re like a boarder—gliding over them and sometimes even making them look cool."'
    },
    {'quote': '"The world is your oyster; make sure you enjoy every pearl!"'},
    {
      'quote':
          '"The world is your stage, and yes, sometimes there are awkward pauses."'
    },
    {
      'quote':
          '"The world needs your kind of awesome, even if it’s still in progress."'
    },
    {'quote': '"The world needs your unique weirdness. Don’t hide it."'},
    {'quote': '"There is no failure. Only feedback." '},
    {
      'quote':
          '"Things change. And friends leave. Life doesn’t stop for anybody."'
    },
    {
      'quote':
          '"To be yourself in a world that is constantly trying to make you something else is the greatest accomplishment." '
    },
    {
      'quote':
          '"To live is the rarest thing in the world. Most people exist, that is all." '
    },
    {'quote': '"To live will be an awfully big adventure."'},
    {'quote': '"To love oneself is the beginning of a lifelong romance."'},
    {
      'quote':
          '"To succeed in life, you need three things: a wishbone, a backbone, and a funny bone."'
    },
    {
      'quote':
          '"To succeed in life, you need two things: ignorance and confidence."'
    },
    {'quote': '"Turn your can’ts into cans and your dreams into plans!"'},
    {'quote': '"We all have a secret life, we all want to be someone else."'},
    {
      'quote':
          '"We are all in the gutter, but some of us are looking at the stars."'
    },
    {
      'quote':
          '"We are what we repeatedly do. Excellence, then, is not an act, but a habit." '
    },
    {'quote': '"We can’t help everyone, but everyone can help someone." '},
    {'quote': '"We do not remember days; we remember moments."'},
    {
      'quote':
          '"We need to stop and be thankful for the people who make a difference in our lives."'
    },
    {
      'quote':
          '"We’re all in this together." — The Hunger Games by Suzanne Collins'
    },
    {
      'quote':
          '"What lies behind us and what lies before us are tiny matters compared to what lies within us." '
    },
    {'quote': '"What we think, we become."'},
    {
      'quote':
          '"What’s in a name? That which we call a rose by any other name would smell as sweet."'
    },
    {
      'quote':
          '"When in doubt, dance it out. Even if nobody else gets it, you will."'
    },
    {
      'quote':
          '"When in doubt, just remember: even the brightest stars were once just a bunch of hot gas."'
    },
    {
      'quote':
          '"When in doubt, remember all the times you thought you couldn’t—and then did."'
    },
    {
      'quote':
          '"When life gets overwhelming, remember to take a break and breathe!"'
    },
    {
      'quote':
          '"When life gets tough, remember: even diamonds are made under pressure!"'
    },
    {'quote': '"When life gives you curves, learn to ride the rollercoaster!"'},
    {
      'quote':
          '"When life gives you lemons, just remember: some people are out here making lemonade with worse ingredients."'
    },
    {
      'quote':
          '"When the going gets tough, remember why you started in the first place!"'
    },
    {'quote': '"When the going gets tough, the tough get going—so rise up!"'},
    {
      'quote':
          '"When you face challenges, remember: diamonds are made under pressure!"'
    },
    {
      'quote':
          '"When you feel like giving up, remember all the times you thought you’d fail—and didn’t."'
    },
    {
      'quote':
          '"When you feel lost, remember that even detours can lead to beautiful places."'
    },
    {
      'quote':
          '"When you feel lost, remember: even GPS recalculates. Keep going!"'
    },
    {
      'quote': '"When you feel overwhelmed, just take it one breath at a time."'
    },
    {
      'quote':
          '"When you feel overwhelmed, remember to take a deep breath and just be."'
    },
    {
      'quote':
          '"When you’re in a slump, just remember—it’s a chapter, not the whole book."'
    },
    {
      'quote':
          '"You are a beautiful work in progress—embrace every part of the journey!"'
    },
    {
      'quote':
          '"You are a star in your own right—shine brightly and light up the night!"'
    },
    {
      'quote':
          '"You are braver than you believe, stronger than you seem, and smarter than you think."'
    },
    {
      'quote':
          '"You are capable of amazing things—just take it one step at a time!"'
    },
    {
      'quote': '"You are capable of amazing things—never doubt your abilities!"'
    },
    {
      'quote':
          '"You are capable of amazing things—never underestimate your potential!"'
    },
    {
      'quote':
          '"You are more powerful than you know—believe in your inner superhero!"'
    },
    {
      'quote':
          '"You are not alone on this journey; we’re all learning together!"'
    },
    {
      'quote':
          '"You are not defined by your mistakes; you are defined by how you rise from them."'
    },
    {'quote': '"You are stronger than any challenge that comes your way!"'},
    {
      'quote': '"You are stronger than you think, and braver than you believe!"'
    },
    {
      'quote':
          '"You are the architect of your life—design it the way you want!"'
    },
    {
      'quote':
          '"You are the main character in your life’s story—make it an epic one!"'
    },
    {
      'quote':
          '"You are the plot twist that’s going to make this story unforgettable."'
    },
    {'quote': '"You are the sum of your experiences—make them count!"'},
    {'quote': '"You are what you believe yourself to be." — Paulo Coelho'},
    {
      'quote':
          '"You are your own best thing." — The Bluest Eye by Toni Morrison'
    },
    {
      'quote':
          '"You can’t blame gravity for falling in love." — Albert Einstein'
    },
    {
      'quote':
          '"You can’t go back and change the beginning, but you can start where you are and change the ending."'
    },
    {
      'quote':
          '"You can’t stop the future. You can’t rewind the past. The only way to learn the secret is to press play." '
    },
    {'quote': '"You can’t stop the waves, but you can learn to surf."'},
    {
      'quote':
          '"You can’t use up creativity. The more you use, the more you have." '
    },
    {
      'quote':
          '"You don’t have to be great to start, but you have to start to be great."'
    },
    {
      'quote':
          '"You don’t have to be perfect to be amazing. Just show up and give it your best shot."'
    },
    {
      'quote':
          '"You don’t have to be perfect to be amazing—just be authentically you!"'
    },
    {
      'quote':
          '"You don’t have to be unstoppable—just keep taking that next step."'
    },
    {'quote': '"You don’t have to do it all. Just start with one thing."'},
    {
      'quote':
          '"You don’t need a perfect plan. Just start and adjust along the way."'
    },
    {
      'quote':
          '"You don’t need a reason to shine. Just do it because it feels right."'
    },
    {'quote': '"You don’t need permission to be awesome. You already are."'},
    {
      'quote':
          '"You don’t need to be anyone else’s version of successful. Be your own."'
    },
    {
      'quote':
          '"You don’t need to be fearless. Just be brave enough to take the first step."'
    },
    {'quote': '"You don’t need to be perfect to be proud of yourself."'},
    {'quote': '"You don’t need to be perfect to be proud of yourself."'},
    {
      'quote':
          '"You don’t need to have a plan—sometimes the best things happen by accident."'
    },
    {
      'quote':
          '"You don’t need to have it all figured out by now. Even Google takes a second to search."'
    },
    {
      'quote':
          '"You don’t need to have it all figured out; just keep moving forward!"'
    },
    {
      'quote':
          '"You don’t need to have it all together. Progress is still progress."'
    },
    {
      'quote':
          '"You don’t need to know where the road leads. Just keep walking—you’ll figure it out."'
    },
    {
      'quote':
          '"You don’t need to know where you’re going to take the next step."'
    },
    {
      'quote':
          '"You don’t need to see the whole path. Just take the first step."'
    },
    {
      'quote':
          '"You have brains in your head. You have feet in your shoes. You can steer yourself any direction you choose."'
    },
    {
      'quote':
          '"You have everything you need to succeed within you—believe it!"'
    },
    {'quote': '"You have everything you need within you—trust the process!"'},
    {
      'quote':
          '"You have the power to create change—don’t underestimate your impact!"'
    },
    {'quote': '"You have the power to create your own destiny." '},
    {
      'quote':
          '"You have the power to rewrite your narrative—make it a bestseller!"'
    },
    {'quote': '"You have to be a little bit crazy to do something great." '},
    {
      'quote':
          '"You have to fight to reach your dream. You have to sacrifice and work hard for it."'
    },
    {
      'quote':
          '"You may not have all the answers, but at least you’re asking some pretty interesting questions."'
    },
    {
      'quote':
          '"You may not have all the answers, but you’re still asking the right questions."'
    },
    {
      'quote':
          '"You may not know where you’re headed, but you’re moving forward—and that’s enough."'
    },
    {
      'quote':
          '"You might not see it yet, but you’re growing in all the ways that matter."'
    },
    {
      'quote':
          '"You miss 100% of the naps you don\'t take, but also 100% of the opportunities you don\'t chase."'
    },
    {'quote': '"You’re a beautiful blend of chaos and magic—embrace it!"'},
    {
      'quote':
          '"You’re a dreamer, a doer, and a believer—keep pushing those boundaries!"'
    },
    {
      'quote': '"You’re a force of nature; embrace your power and let it flow!"'
    },
    {
      'quote':
          '"You’re a limited edition, and that’s way more interesting than being a mass-produced item!"'
    },
    {
      'quote':
          '"You’re a limited edition—own your uniqueness and shine bright!"'
    },
    {
      'quote':
          '"You’re a limited-time offer—so make sure to shine bright and grab everyone’s attention!"'
    },
    {'quote': '"You’re a masterpiece in progress. No rush to finish."'},
    {
      'quote':
          '"You’re a masterpiece—keep painting and perfecting your own canvas!"'
    },
    {
      'quote':
          '"You’re a rainbow in a world full of gray—let your colors shine!"'
    },
    {'quote': '"You’re a work of art in progress—don’t rush the masterpiece!"'},
    {
      'quote':
          '"You’re allowed to be a work in progress and still be proud of how far you’ve come."'
    },
    {
      'quote':
          '"You’re allowed to be proud of your progress, even if it feels small."'
    },
    {
      'quote':
          '"You’re allowed to change your mind and start fresh. It’s part of growing."'
    },
    {
      'quote':
          '"You’re allowed to take breaks. Even the best journeys have rest stops."'
    },
    {
      'quote':
          '"You’re braver than you believe, and stronger than you seem, and smarter than you think." '
    },
    {
      'quote':
          '"You’re braver than you believe, stronger than you seem, and smarter than you think!"'
    },
    {
      'quote':
          '"You’re capable of achieving great things. Don’t sell yourself short."'
    },
    {
      'quote':
          '"You’re capable of more than you realize. Keep surprising yourself."'
    },
    {
      'quote':
          '"You’re capable of more than you think. Keep surprising yourself."'
    },
    {'quote': '"You’re doing better than you think. Cut yourself some slack."'},
    {
      'quote':
          '"You’re doing better than you think—just keep showing up, even if it’s in sweatpants."'
    },
    {
      'quote':
          '"You’re doing great, even if it feels like you’re just treading water."'
    },
    {
      'quote':
          '"You’re like a cup of coffee: strong, hot, and capable of waking up the world around you!"'
    },
    {
      'quote':
          '"You’re like a cupcake in a world full of muffins—stand out and sprinkle some joy!"'
    },
    {
      'quote':
          '"You’re like a diamond—sometimes it takes pressure to bring out your shine."'
    },
    {
      'quote':
          '"You’re like a firework; you just need the right spark to light up the sky!"'
    },
    {
      'quote':
          '"You’re like a puzzle piece—unique and essential to the big picture!"'
    },
    {
      'quote':
          '"You’re like a Wi-Fi signal—stronger than you think, even if you drop out sometimes."'
    },
    {
      'quote':
          '"You’re more capable than your doubts make you think. Keep proving them wrong."'
    },
    {
      'quote':
          '"You’re more resilient than a cracked phone screen. Keep bouncing back."'
    },
    {
      'quote': '"You’re more resilient than a rubber band. Keep bouncing back."'
    },
    {
      'quote':
          '"You’re more resilient than you think. Keep surprising yourself."'
    },
    {'quote': '"You’re more than the things you haven’t figured out yet."'},
    {
      'quote':
          '"You’re more than your struggles. You’re the way you rise above them."'
    },
    {
      'quote':
          '"You’re never too young to change the world—start with your own corner!"'
    },
    {
      'quote':
          '"You’re not a background character. You’re the star of your own show."'
    },
    {
      'quote':
          '"You’re not a failure—you’re just figuring things out, one step at a time."'
    },
    {
      'quote': '"You’re not a finished product, and that’s okay. Keep growing."'
    },
    {
      'quote':
          '"You’re not a puzzle piece trying to fit in. You’re creating your own masterpiece."'
    },
    {
      'quote':
          '"You’re not a puzzle piece trying to fit in—you’re the whole picture, and it’s okay if others don’t see it yet."'
    },
    {
      'quote':
          '"You’re not alone on this journey; we’re all figuring it out together!"'
    },
    {
      'quote':
          '"You’re not an imposter. You’re a work in progress, just like everyone else."'
    },
    {
      'quote':
          '"You’re not behind. You’re just fashionably late to your own awesome future."'
    },
    {
      'quote':
          '"You’re not behind; you’re exactly where you’re supposed to be."'
    },
    {'quote': '"You’re not behind; you’re just on your own unique timeline."'},
    {
      'quote':
          '"You’re not behind; you’re just warming up for a stronger comeback."'
    },
    {
      'quote':
          '"You’re not broken; you’re just rearranging your pieces to make something even better."'
    },
    {
      'quote':
          '"You’re not defined by a single moment. Your story is still unfolding."'
    },
    {
      'quote':
          '"You’re not defined by one moment. Your story has endless chapters."'
    },
    {'quote': '"You’re not defined by your fears, but by how you face them."'},
    {
      'quote':
          '"You’re not defined by your struggles. You’re defined by how you keep going."'
    },
    {'quote': '"You’re not failing. You’re figuring out what works for you."'},
    {
      'quote':
          '"You’re not failing; you’re just buffering. The next chapter’s loading."'
    },
    {
      'quote':
          '"You’re not falling apart; you’re just coming together in a new way."'
    },
    {
      'quote':
          '"You’re not falling apart—you’re just rearranging yourself into something even cooler."'
    },
    {
      'quote':
          '"You’re not falling behind. You’re just carving out your own path."'
    },
    {
      'quote': '"You’re not falling behind; you’re just setting your own pace."'
    },
    {'quote': '"You’re not here to be perfect; you’re here to be real."'},
    {
      'quote':
          '"You’re not here to just exist. You’re here to leave your own kind of mark."'
    },
    {
      'quote':
          '"You’re not just a face in the crowd; you’re the whole package!"'
    },
    {
      'quote':
          '"You’re not just living; you’re creating a life full of memories!"'
    },
    {
      'quote':
          '"You’re not just part of the universe; you are the universe in a human form!"'
    },
    {
      'quote':
          '"You’re not just surviving—you’re growing through what you’re going through."'
    },
    {
      'quote':
          '"You’re not late. You’re just right on time for your own adventure."'
    },
    {
      'quote': '"You’re not lost; you’re just on your way to finding yourself."'
    },
    {
      'quote':
          '"You’re not lost; you’re just taking the scenic route. The view’s not so bad, right?"'
    },
    {'quote': '"You’re not lost—you’re just exploring all the possibilities."'},
    {'quote': '"You’re not lost—you’re just taking the scenic route."'},
    {'quote': '"You’re not on anyone else’s timeline. Move at your own pace."'},
    {
      'quote':
          '"You’re not running out of time; you’re just preparing for the right moment."'
    },
    {
      'quote':
          '"You’re not stuck in a rut; you’re gearing up for your next leap."'
    },
    {
      'quote':
          '"You’re not stuck. You’re just figuring out which way to go next."'
    },
    {
      'quote':
          '"You’re not stuck; you’re just on a detour that will make your story even better."'
    },
    {
      'quote':
          '"You’re not too late for anything. Your journey is happening right on time."'
    },
    {
      'quote':
          '"You’re not your mistakes. You’re the lessons you’ve learned from them."'
    },
    {
      'quote':
          '"You’re stronger than the doubt in your mind. Keep pushing through."'
    },
    {
      'quote':
          '"You’re stronger than the stress that tries to weigh you down. Keep climbing."'
    },
    {
      'quote':
          '"You’re stronger than yesterday. Keep showing up, even when it’s hard."'
    },
    {
      'quote':
          '"You’re stronger than you give yourself credit for. Keep proving it to yourself."'
    },
    {
      'quote':
          '"You’re stronger than you think—like, probably could beat up a garden gnome strong."'
    },
    {
      'quote':
          '"You’re the artist of your life. Don’t be afraid to use bold colors."'
    },
    {
      'quote':
          '"You’re the author of your life. Write a story you’d be proud to read."'
    },
    {
      'quote':
          '"You’re the author of your own destiny—write a story worth telling!"'
    },
    {'quote': '"You’re the author of your own story—make it a bestseller!"'},
    {'quote': '"You’re the captain of your ship—navigate your own course!"'},
    {
      'quote':
          '"You’re the hero of your own story. Keep fighting for the happy ending."'
    },
    {
      'quote':
          '"You’re the kind of person who turns lemons into a five-star lemonade stand."'
    },
    {
      'quote':
          '"You’re the main character in your life’s movie—make it a blockbuster!"'
    },
    {
      'quote':
          '"You’re the only person who can live your life. Make it a story worth telling."'
    },
    {'quote': '"You’ve got a story to tell—make it one worth listening to!"'},
    {
      'quote':
          '"You’ve got dreams? Chase them like you’re trying to catch a shooting star!"'
    },
    {
      'quote':
          '"You’ve got the power to write your own script—don’t let anyone else hold the pen!"'
    },
    {
      'quote':
          '"You’ve got this—just put one foot in front of the other and keep moving!"'
    },
    {
      'quote':
          '"Your awkward moments are just future stories you’ll laugh about."'
    },
    {'quote': '"Your doubts don’t define you; your determination does."'},
    {
      'quote':
          '"Your dreams are like stars—sometimes you just need to reach for them!"'
    },
    {
      'quote':
          '"Your dreams are valid—so go out and chase them like you mean it!"'
    },
    {
      'quote':
          '"Your future is a blank canvas—make sure to splash it with bold colors!"'
    },
    {
      'quote':
          '"Your future is bright. Don’t let today’s clouds block your vision."'
    },
    {'quote': '"Your future is bright; wear shades and embrace the glow!"'},
    {
      'quote':
          '"Your future is wide open. Start painting it in your own colors."'
    },
    {
      'quote':
          '"Your growth doesn’t need to be visible to be real. Keep going."'
    },
    {
      'quote':
          '"Your growth might not be obvious, but that doesn’t mean it isn’t happening."'
    },
    {'quote': '"Your happiness is in your hands—make it a priority!"'},
    {
      'quote':
          '"Your imagination is a powerful tool—use it to create the life you want!"'
    },
    {
      'quote':
          '"Your journey doesn’t have to look like anyone else’s—it’s yours."'
    },
    {
      'quote':
          '"Your journey doesn’t have to look like anyone else’s—just like your playlist."'
    },
    {
      'quote':
          '"Your journey doesn’t need anyone else’s approval. Make it your own."'
    },
    {
      'quote':
          '"Your journey is uniquely yours—don’t compare it to anyone else’s!"'
    },
    {
      'quote':
          '"Your journey is yours alone, and that’s what makes it special."'
    },
    {
      'quote':
          '"Your journey may be long, but every step you take is a step closer to your goals."'
    },
    {
      'quote':
          '"Your journey may not be easy, but it will be worth it—keep going!"'
    },
    {
      'quote':
          '"Your laughter is contagious—share it freely and spread the joy!"'
    },
    {
      'quote':
          '"Your laughter is your superpower—use it to brighten the world!"'
    },
    {
      'quote':
          '"Your life does not get better by chance, it gets better by change."'
    },
    {'quote': '"Your life is your canvas. Don’t be afraid to make a mess."'},
    {'quote': '"Your life is your message to the world—make it inspiring!"'},
    {
      'quote':
          '"Your life isn’t meant to be a straight line. Embrace the twists and turns."'
    },
    {
      'quote':
          '"Your mistakes do not define you; they help you learn and grow."'
    },
    {
      'quote':
          '"Your path might not be straight, but that doesn’t mean it’s not leading somewhere amazing."'
    },
    {'quote': '"Your potential is bigger than any challenge you face."'},
    {
      'quote':
          '"Your potential is limitless—don’t be afraid to push the boundaries!"'
    },
    {'quote': '"Your potential is limitless—don’t let fear hold you back!"'},
    {'quote': '"Your resilience is your greatest strength. Keep using it."'},
    {'quote': '"Your setbacks are just set-ups for a stronger comeback."'},
    {'quote': '"Your smile can change the world—so wear it proudly!"'},
    {
      'quote': '"Your smile is your best accessory; wear it everywhere you go!"'
    },
    {
      'quote':
          '"Your story is just getting started—make sure you write it in bright colors!"'
    },
    {'quote': '"Your story is yours to write. Make it one you’re proud of."'},
    {'quote': '"Your story isn’t over yet. The best parts are still to come."'},
    {
      'quote':
          '"Your story isn’t written in stone; it’s written in pencil, and you hold the eraser."'
    },
    {
      'quote':
          '"Your strength is in your ability to keep trying, no matter what."'
    },
    {'quote': '"Your unique weirdness is your superpower. Don’t hide it."'},
    {
      'quote':
          '"Your uniqueness is your strength. Don’t water yourself down to fit in."'
    },
    {
      'quote':
          '"Your uniqueness is your strength—embrace it like a badge of honor!"'
    },
    {
      'quote':
          '"Your value isn’t measured by how perfect you are. You’re enough as is."'
    },
    {
      'quote':
          '"Your vibe attracts your tribe—so keep shining and let the good people come to you!"'
    },
    {
      'quote':
          '"Your vibe attracts your tribe—so make sure you\'re radiating good Wi-Fi signals!"'
    },
    {'quote': '“Ambition is the fuel, but sometimes it runs out of gas.”'},
    {
      'quote':
          '“Being busy is not the same as being productive, but it sure feels good.”'
    },
    {'quote': '“Caution is the silent partner in every risky venture.”'},
    {'quote': '“Change is inevitable, except from a vending machine.”'},
    {
      'quote': '“Charity begins at home, but it often stops at the front door.”'
    },
    {
      'quote':
          '“Consensus is just a fancy word for everyone agreeing to disagree.”'
    },
    {'quote': '“Cynicism is just optimism that’s been through the wringer.”'},
    {
      'quote': '“Each star claims it only shines for itself, never the galaxy.”'
    },
    {
      'quote':
          '“Every ‘expert’ knows everything, except when to admit they don’t.”'
    },
    {'quote': '“Every ‘yes’ is just a ‘maybe’ in disguise.”'},
    {
      'quote':
          '“Every ant swears it’s just doing its part, never a contributor to the hill.”'
    },
    {
      'quote':
          '“Every cloud has a silver lining, but it often comes with rain.”'
    },
    {'quote': '“Every comfort zone is just a well-decorated prison.”'},
    {
      'quote':
          '“Every decision is a team effort, until the blame needs to be assigned.”'
    },
    {
      'quote':
          '“Every firestarter claims they were just trying to light a candle.”'
    },
    {
      'quote':
          '“Every generation thinks it invented rebellion, but they all just inherited it.”'
    },
    {'quote': '“Every great idea starts with someone else’s failure.”'},
    {'quote': '“Every hero was once a bystander too afraid to intervene.”'},
    {
      'quote': '“Every pot has a lid, but sometimes the lid is a little rusty.”'
    },
    {'quote': '“Every problem is just an opportunity wearing a disguise.”'},
    {
      'quote': '“Every puzzle has a missing piece, but no one knows which one.”'
    },
    {'quote': '“Every raindrop blames the cloud for the flood.”'},
    {'quote': '“Every revolution is just a remix of the last one.”'},
    {
      'quote':
          '“Every wave insists it’s just part of the ocean, never the tsunami.”'
    },
    {
      'quote':
          '“Everyone loves a good story, as long as they’re not the subject.”'
    },
    {'quote': '“Everyone wants change until it comes knocking at their door.”'},
    {
      'quote':
          '“Everyone wants to be a leader, but nobody wants to carry the weight.”'
    },
    {'quote': '“Fame is like a spotlight—great until it blinds you.”'},
    {'quote': '“Hope is a great thing, just don’t bank on it.”'},
    {'quote': '“In a room full of mirrors, nobody sees the cracks.”'},
    {'quote': '“In the age of information, ignorance is just a click away.”'},
    {
      'quote':
          '“In the game of life, everyone’s a critic until it’s their turn to perform.”'
    },
    {
      'quote':
          '“In the game of life, everyone’s a player until it’s time to pay.”'
    },
    {
      'quote':
          '“In the library of life, everyone is reading the same bestseller.”'
    },
    {
      'quote': '“In the orchestra of life, everyone wants to be the conductor.”'
    },
    {
      'quote':
          '“Integrity is what you do when no one is watching—unless there’s a camera.”'
    },
    {'quote': '“Life’s a journey, and most people forget to pack a map.”'},
    {'quote': '“No leaf believes it sparked the wildfire.”'},
    {'quote': '“No single grain of sand thinks it built the desert.”'},
    {'quote': '“Not one pebble thinks it caused the landslide.”'},
    {'quote': '“Perception is reality, unless you have glasses.”'},
    {'quote': '“Promises are like soap bubbles—beautiful until they pop.”'},
    {
      'quote':
          '“Simplicity is the ultimate sophistication—unless you complicate it.”'
    },
    {
      'quote':
          '“Success is a ladder—too bad most people are afraid of heights.”'
    },
    {
      'quote':
          '“The best way to predict the future is to deny any responsibility for it.”'
    },
    {'quote': '“The bigger the dream, the heavier the snooze button.”'},
    {'quote': '“The finest art is often just a splash of chaos in a frame.”'},
    {
      'quote':
          '“The grass is always greener when you’re not the one mowing it.”'
    },
    {'quote': '“The louder the opinion, the softer the argument.”'},
    {'quote': '“The loudest complaints often come from the quietest mouths.”'},
    {
      'quote':
          '“The loudest voice in the room is usually the one with the least to say.”'
    },
    {
      'quote':
          '“The more you know, the more you realize how little you actually know.”'
    },
    {
      'quote':
          '“The road to success is paved with good intentions… and a few detours.”'
    },
    {'quote': '“Trust is a fragile thing, easily shattered by doubt.”'},
    {'quote': '“Unity is strength, unless there’s a free lunch involved.”'},
    {'quote': '“When it rains, it pours, but nobody remembers the drought.”'},
    {
      'quote':
          '“Wisdom is knowing how to avoid the consequences of being smart.”'
    },
    {'quote': '“Wisdom is often just the accumulated regrets of youth.”'}
  ];

  RxList<Map<String, dynamic>> goalsList = <Map<String, dynamic>>[].obs;
  Future<void> initializeGoals() async {
    final GoalsService goalsService = GoalsService();
    goalsList.value = await goalsService.fetchGoals();
  }

  void updateGoal(String goalId, bool status) async {
    final success = await GoalsService().updateGoalStatus(goalId, status);
    if (success) {
      final goalIndex = goalsList.indexWhere((goal) => goal['id'] == goalId);
      if (goalIndex != -1) {
        goalsList[goalIndex]['isCompleted'](status);
        goalsList.refresh();
        delayedRemovalGoals.add(goalId);
        Future.delayed(const Duration(seconds: 2), () {
          delayedRemovalGoals.remove(goalId);
          goalsList.removeAt(goalIndex);
          goalsList.refresh();
        });
      }
    }
  }

  final delayedRemovalGoals = <String>[].obs;

  final BottomNavbarController bottomNavbarController =
      Get.put(BottomNavbarController());
  RxList<Map<String, dynamic>> detailsList = <Map<String, dynamic>>[].obs;
  Future<RxList<Map<String, dynamic>>> fetchAndSetDays() async {
    try {
      final DayService dayService = DayService();
      final fetchedDays = await dayService.fetchDays();

      if (fetchedDays != null) {
        detailsList.value = fetchedDays.map((day) {
          return {
            'id': day['id'],
            'date':
                DateFormat('EEEE, MMM d').format(DateTime.parse(day['date'])),
            'emotions': day['emotions'].isNotEmpty ? day['emotions'] : [],
            'sleep': day['sleep'],
            'social': day['social'],
            'notes': day['notes'],
            'avatar': day['mood'] == 'Great'
                ? kGreatEmoji
                : day['mood'] == 'Good'
                    ? kHappyEmoji
                    : day['mood'] == 'Meh'
                        ? kOkayEmoji
                        : day['mood'] == 'Sad'
                            ? kSadEmoji
                            : day['mood'] == 'Very Sad'
                                ? kDepressedEmoji
                                : kGreatEmoji,
            'mood': day['mood'],
            'goals': day['goals']
          };
        }).toList();
        log(detailsList.toString(), name: 'TESTING');

        updateFilteredList();
      }
    } catch (e) {
      log('Error fetching days: $e');
      // showCustomSnackbar('Error!!', 'Error fetching days: $e');
    }

    return detailsList;
  }

  Future<void> updateDay(
      {required String id,
      required String date,
      required String notes,
      required String mood,}) async {
    try {
      final apiService = DayService();
      await apiService.editDay(
        id: id,
        date: date,
        dayStatus: mood == 'Great'
            ? 4
            : mood == 'Good'
                ? 3
                : mood == 'Meh'
                    ? 2
                    : mood == 'Sad'
                        ? 1
                        : 0,
        emotions: selectedEmotion.toList(),
        sleep: selectedSleep.value,
        notes: notes,
        social: selectedSocial.toList(),
      );
      fetchAndSetDays();
      selectedEmotion.clear();
      selectedSleep.value = '';
      selectedSocial.clear();
    } catch (e) {}
  }

  RxList<Map<String, dynamic>> get filteredDetailsList {
    final selectedMonth =
        DateFormat.MMM().format(bottomNavbarController.selectedDate.value);

    final sortedList = detailsList
        .where((item) => item['date'].contains(selectedMonth))
        .toList()
      ..sort((a, b) {
        final dateA = DateFormat('EEEE, MMM d').parse(a['date']);
        final dateB = DateFormat('EEEE, MMM d').parse(b['date']);
        return dateB.compareTo(dateA);
      });

    return sortedList.obs;
  }

  void updateOrAddMood(String selectedAvatar, String feeling) async {
  final dayService = DayService();
  const moods = {0: "Very Sad", 1: "Sad", 2: "Meh", 3: "Good", 4: "Great"};


  try {
    
    final newDay = await dayService.addDay(
      date: DateTime.now(),
      dayStatus: moods.entries.firstWhere((e) => e.value == feeling).key,
      emotions: [],
      sleep: '',
      notes: '',
      social: [],
    );
    print(newDay.toString());

    if (newDay != null) {
      await fetchAndSetDays();
      final fetchedDay = detailsList.firstWhere(
        (day) => day['id'] == newDay['_id'],
      );
      Get.toNamed(
        kDiaryScreenRoute,
        arguments: {
          'id': fetchedDay['id'],
          'emotions': fetchedDay['emotions'],
          'sleep': fetchedDay['sleep'],
          'social': fetchedDay['social'],
          'notes': fetchedDay['notes'],
          'date': fetchedDay['date'],
          'dayMood': fetchedDay['mood'],
        },
      );
    }
  } catch (e) {
    log('Error while adding mood: $e');
    showCustomSnackbar("Error", "Failed to add mood");
  }
}



  Rx<DateTime> selectedDate = DateTime.now().obs;
  RxList<String> selectedSocial = <String>[].obs;
  RxList<String> selectedEmotion = <String>[].obs;
  RxString moodselected = 'Great'.obs;

  void updateSelectedSocial(String social) {
    if (selectedSocial.contains(social)) {
      selectedSocial.remove(social);
    } else {
      selectedSocial.add(social);
    }
  }

  void updateSelectedEmotion(String social) {
    if (selectedEmotion.contains(social)) {
      selectedEmotion.remove(social);
    } else {
      selectedEmotion.add(social);
    }
  }

  RxList<Map<String, dynamic>> emotionsList = <Map<String, dynamic>>[
    {
      'image': kFrust,
      'text': 'Frustrated',
    },
    {
      'image': kEnvy,
      'text': 'Envy',
    },
    {
      'image': kBoredeom,
      'text': 'Boredom',
    },
    {
      'image': kLonely,
      'text': 'Lonely',
    },
    {
      'image': kLost,
      'text': 'Lost',
    },
    {
      'image': kNostalgia,
      'text': 'Nostalgia',
    },
    {
      'image': kExcited,
      'text': 'Excited',
    },
    {
      'image': kLove,
      'text': 'Love',
    },
    {
      'image': kPressured,
      'text': 'Pressured',
    },
    {
      'image': kFear,
      'text': 'Fear',
    },
    {
      'image': kTired,
      'text': 'Tired',
    },
    {
      'image': kProud,
      'text': 'Proud',
    },
    {
      'image': kNervous,
      'text': 'Nervous',
    },
    {
      'image': kWorried,
      'text': 'Worried',
    },
    {
      'image': kDepression,
      'text': 'Depression',
    },
    {
      'image': kEmbarassed,
      'text': 'Embarassed',
    },
    {
      'image': kPurpleMonster,
      'text': 'Anxiety',
    },
    {
      'image': kCurious,
      'text': 'Curious',
    },
  ].obs;
  RxList<Map<String, dynamic>> sleepList = <Map<String, dynamic>>[
    {
      'image': kGreatSleep,
      'text': 'Great\nSleep',
    },
    {
      'image': kGoodSleep,
      'text': 'Good\nSleep',
    },
    {
      'image': kMehSleep,
      'text': 'Meh\nSleep',
    },
    {
      'image': kBadSleep,
      'text': 'Bad\nSleep',
    },
  ].obs;
  RxList<Map<String, dynamic>> socialsList = <Map<String, dynamic>>[
    {
      'image': kRomance,
      'text': 'Romance',
    },
    {
      'image': kSchool,
      'text': 'School',
    },
    {
      'image': kFamily,
      'text': 'Family',
    },
    {
      'image': kPet,
      'text': 'Pet',
    },
    {
      'image': kFriends,
      'text': 'Friends',
    },
    {
      'image': kWork,
      'text': 'Work',
    },
    {
      'image': kAccquaince,
      'text': 'Peer',
    },
    {
      'image': kSocialNetwork,
      'text': 'Social\nNetworks',
    },
  ].obs;
  // RxString selectedEmotion = ''.obs;
  // void updateSelectedEmotion(String emotion) {
  //   selectedEmotion.value = emotion;
  // }

  RxString selectedSleep = ''.obs;
  void updateSelectedSleep(String sleep) {
    selectedSleep.value = sleep;
  }

  void incrementMonth() {
    selectedDate.value = DateTime(
      selectedDate.value.year,
      selectedDate.value.month + 1,
      selectedDate.value.day,
    );
    updateFilteredList();
  }

  void decrementMonth() {
    selectedDate.value = DateTime(
      selectedDate.value.year,
      selectedDate.value.month - 1,
      selectedDate.value.day,
    );
    updateFilteredList();
  }

  RxList<Map<String, dynamic>> filteredDetailList =
      <Map<String, dynamic>>[].obs;

  void updateFilteredList() {
    final selectedMonth = DateFormat('MMM').format(selectedDate.value);
    filteredDetailList.value = detailsList
        .where((item) => item['date'].contains(selectedMonth))
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    initializeGoals();
    fetchAndSetDays();
    updateFilteredList();
  }
}
