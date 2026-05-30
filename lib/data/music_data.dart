import '../models/music_model.dart';

class MusicData {
  static const List<Album> albums = [
    Album(
      id: 'a1',
      title: 'Carry the flamme',
      year: '2024',
      genre: 'Soul / R&B',
      description:
          'Un voyage émotionnel à travers les profondeurs de l\'âme humaine, avec des mélodies envoûtantes générées par Suno AI.',
      imagePath: 'asset/images/album1.jfif',
      gradientColors: ['#FF6B35', '#F7931E'],
      songs: [
        Song(
          id: 's1_1',
          title: 'Carry the flamme',
          duration: '3:58',
          genre: 'reggae soul fusion, reggae, soul',
          description:
              'La chanson d\'ouverture qui annonce un voyage musical épique.',
          lyrics: '''[Verse 1]
You gave me the spark
In a room full of rain
Little red ember
In the heel of my name

I held it in my palm
Till it burned through the dark
Now I know your lesson
Runs hotter than a spark

[Pre-Chorus]
When the cold wind came
I didn’t fold
I kept that glow
In my bones

[Chorus]
Carry the flame
Carry the flame
Through the smoke and the ache
Carry the flame

Carry the flame
Carry the flame
If I stumble, I’ll rise
And carry the flame

[Verse 2]
I’ve seen empty streets
And I’ve seen hard days
Hands full of goodbyes
And a thousand gray ways

But your voice in my chest
Says don’t let it die
So I lift up my chin
And I aim it at the sky

[Pre-Chorus]
When the cold wind came
I didn’t fold
I kept that glow
In my bones

[Chorus]
Carry the flame
Carry the flame
Through the smoke and the ache
Carry the flame

Carry the flame
Carry the flame
If I stumble, I’ll rise
And carry the flame

[Bridge]
Let the night press in
Let it test my heart
I was built from the break
I was made for the spark

[Final Chorus]
Carry the flame
Carry the flame
Through the smoke and the ache
Carry the flame

Carry the flame
Carry the flame
If I stumble, I’ll rise
And carry the flame''',
        ),
        Song(
          id: 's1_2',
          title: 'Heavenly Father',
          duration: '3:27',
          genre: 'reggae soul fusion, reggae, soul',
          description:
              'Une ballade puissante sur l\'amour qui transcende le temps.',
          lyrics: '''[Verse 1]
Heavenly father
I came in worn
Hands full of pieces
Heart all torn

I laid down my pride
By the doorway light
You knew my name
Before the fight

[Pre-Chorus]
You meet me here
When I’m low
You pull me close
You won’t let go

[Chorus]
Heavenly father
Hold me now
Heavenly father
Show me how

When I fall apart
You stay near
Heavenly father
I’m still here

[Verse 2]
Dust on my shoes
Rain on my sleeve
I brought my fear
You still receive

You turn my shame
Into a song
You make me brave
When I feel small

[Pre-Chorus]
You meet me here
When I’m low
You pull me close
You won’t let go

[Chorus]
Heavenly father
Hold me now
Heavenly father
Show me how

When I fall apart
You stay near
Heavenly father
I’m still here

[Bridge]
If I can’t see
You still lead
If I can’t stand
You carry me

Broken to whole
Night to dawn
I lift my head
And keep moving on

[Final Chorus]
Heavenly father
Hold me now
Heavenly father
Show me how

When I fall apart
You stay near
Heavenly father
I’m still here

Heavenly father
Lead me through
Heavenly father
I trust You''',
        ),
        Song(
          id: 's1_3',
          title: 'Built On Christ',
          duration: '3:58',
          genre: 'reggae, gospel, soul',
          description: 'Regarder vers l\'avenir avec espoir et détermination.',
          lyrics: '''

[Verse 1]
When the wind keeps shaking my ground
And every voice is a different sound
I was searching, lost in the night
Then You came and gave me light

[Pre-Chorus]
Storms may rise, oceans may move
Still I know the truth I choose

[Chorus]
I’m built on Christ, I will stand
Safe within Your loving hands
When the mountains fall apart
You are the rock beneath my heart

[Verse 2]
Not by power, not by pride
You became my place to hide
Through every valley I walk through
I find my strength inside of You

[Bridge]
You are the cornerstone of my soul
The broken pieces You made whole

[Outro]
My feet may walk uncertain roads
But Christ, You carry every load.

Cela peut fonctionner avec un arrangement : *Reggae jazz fusion, 78 BPM, fingerstyle acoustic guitar, Rhodes jazzy chords, one-drop groove, warm bass, soft choir harmonies, soulful male vocal.*
''',
        ),
        Song(
          id: 's1_3',
          title: 'Change Begins Within',
          duration: '3:58',
          genre: 'reggae, ska, jazz fusion',
          description: 'Regarder vers l\'avenir avec espoir et détermination.',
          lyrics: '''
[Verse 1]
I used to wait for skies to clearUsed to walk with doubt and fearNow I hear a different soundStrength rising from the ground

[Pre-Chorus]
I may bend but I won't breakEvery road is mine to take

[Chorus]
Change begins within my soul
Piece by piece I become whole
Higher than the fear I've known
The strongest seed is slowly grown
[Verse 2]
No more living by yesterday
No more letting dreams fade away
Eyes ahead, heart open wide
I carry hope on the inside
[Bridge]
Mountains standing in my way
Can't stop the light I hold today
[Outro]
New horizon, open sky
Different mind, different life''',
        ),
        Song(
          id: 's1_3',
          title: 'King of My Heart',
          duration: '3:58',
          genre: 'slow ballad, gospel fusion, reggae',
          description: 'Regarder vers l\'avenir avec espoir et détermination.',
          lyrics: '''[Verse 1]
I was chasing shadows
With an empty hand
You met me in the rubble
And I could finally stand

Every broken hallway
Every shut-down door
You were there before me
You were wanting more

[Pre-Chorus]
So take the mess I made
Take the fear I hide
I was made for Your name
I was made to rise

[Chorus]
King of my heart
King of my heart
You make the dark
Fall apart

King of my heart
King of my heart
You hold me close
When I fall hard

[Verse 2]
You know every scar line
You know every prayer
When the ground is shaking
You are still right there

I don't need a crown now
I don't need to prove
All I ever wanted
Was to run to You

[Pre-Chorus]
So take the mess I made
Take the fear I hide
I was made for Your name
I was made to rise

[Chorus]
King of my heart
King of my heart
You make the dark
Fall apart

King of my heart
King of my heart
You hold me close
When I fall hard

[Bridge]
I was lost, You found me
I was weak, You stayed
Every storm that tried me
Could not take my name

I belong to mercy
I belong to You
Every breath I carry
Says I made it through

[Chorus]
King of my heart
King of my heart
You make the dark
Fall apart

King of my heart
King of my heart
You hold me close
When I fall hard''',
        ),
        Song(
          id: 's1_3',
          title: 'Paper Wings',
          duration: '3:58',
          genre: 'reggae jazz fusion, reggae, jazz',
          description: 'Regarder vers l\'avenir avec espoir et détermination.',
          lyrics: '''[Verse 1]
You found me folded small
In a drawer of rain and dust
Thumb on the crease line
Saying I was built to rust

You touched the edges
Like you knew my name
Now the room feels bigger
Since you called the flame

[Pre-Chorus]
Hold on
I’m not breaking
Hold on
I’m only waking

[Chorus]
Wings to fly, wings to fly
Take me up, take me high
Wings to fly, wings to fly
I was made for the sky (made for the sky)

Wings to fly, wings to fly
You and I, you and I
Wings to fly, wings to fly
Watch me rise tonight (rise tonight)

[Verse 2]
I wore the weight of doubt
Like a coat too long
Every step felt heavy
Every dream felt wrong

But your hands were steady
Like a door swung wide
Now the wind is calling
And I’m stepping outside

[Pre-Chorus]
Hold on
I’m not shaking
Hold on
I’m just changing

[Chorus]
Wings to fly, wings to fly
Take me up, take me high
Wings to fly, wings to fly
I was made for the sky (made for the sky)

Wings to fly, wings to fly
You and I, you and I
Wings to fly, wings to fly
Watch me rise tonight (rise tonight)

[Bridge]
If I fall, I’ll learn the line
Between fear and the open sky
If I run, I’ll run to light
With your voice still in my side

[Final Chorus]
Wings to fly, wings to fly
Take me up, take me high
Wings to fly, wings to fly
I was made for the sky (made for the sky)

Wings to fly, wings to fly
You and I, you and I
Wings to fly, wings to fly
Watch me rise tonight (rise tonight)''',
        ),
        Song(
          id: 's1_3',
          title: 'Rise From Inside',
          duration: '3:58',
          genre: 'reggae jazz fusion, reggae, soul',
          description: 'Regarder vers l\'avenir avec espoir et détermination.',
          lyrics: '''


[Verse 1]
I got dust on my shoes from the roads I’ve walked
A thousand silent nights where my heart just talked
People said, "Slow down, don't dream that high"
But stars were moving in my mind

[Pre-Chorus]
I don’t fear the rain anymore
Every battle opened a door

[Chorus]
I rise from inside, I carry the flame
I’m not the same, no, I’m not the same
Every fall gave wings to fly
The power lives inside my mind

[Verse 2]
No mirror tells me who I am
No shadow decides where I stand
I keep walking through unknown skies
With faith alive behind my eyes

[Outro]
Step by step, line by line
I’m building a stronger mind.**
''',
        ),
        Song(
          id: 's1_3',
          title: 'State of Mind',
          duration: '3:58',
          genre: 'reggae jazz fusion, reggae, ska, pop rock',
          description: 'Regarder vers l\'avenir avec espoir et détermination.',
          lyrics: '''[Verse 1]
I woke up with the sun on my face
Heavy clouds, but I kept my pace
People talking, pulling me away
But I choose my road today

[Pre-Chorus]
Storms may come, winds may rise
I keep fire inside my eyes

[Chorus]
It's a state of mind, I won't fall down
Even when the world spins around
Step by step, I cross the line
Life begins inside the mind

[Verse 2]
Every scar became a lesson learned
Every loss became a bridge I turned
I don't chase shadows in the night
I keep moving toward the light

[Outro]
No chains on my soul tonight
Freedom starts inside the mind.''',
        ),
        Song(
          id: 's1_3',
          title: 'Still Be There',
          duration: '3:58',
          genre: 'reggae, jazz, soul',
          description: 'Regarder vers l\'avenir avec espoir et détermination.',
          lyrics: '''[Verse 1]
When your world gets thin
And the floor gives way
Call my name out loud
I'll find my way

If the phone goes dark
And the room feels cold
Keep a little light
I already know

[Pre-Chorus]
You don't have to hold it alone
You don't have to make it through slow
If you're falling, say it, say it
I'll come running, I'll be there

[Chorus]
I will still be there
Still be there
When the rain won't quit
I will still be there
Still be there
Baby, I meant it
(Still be there)

[Verse 2]
When you wear that ache
Like a coat too long
When the smile you fake
Just comes out wrong

I'll bring back your name
When you lose your song
I'll sit right beside you
Till the hurt is gone

[Pre-Chorus]
You don't have to hold it alone
You don't have to make it through slow
If you're falling, say it, say it
I'll come running, I'll be there

[Chorus]
I will still be there
Still be there
When the rain won't quit
I will still be there
Still be there
Baby, I meant it
(Still be there)
(Solo guitar)
[Bridge]
If you break, I'll stay
If you fade, I'll wait
No matter how far
I don't move away

Say my name again
Like a prayer you keep
I'll be on the other side
Of the deep

[Final Chorus]
I will still be there
Still be there
When the rain won't quit
I will still be there
Still be there
Baby, I meant it
I will still be there
Still be there
Right where you are
(Still be there)''',
        ),
        Song(
          id: 's1_3',
          title: 'Rising',
          duration: '3:58',
          genre: 'reggae, jazz, soul',
          description: 'Regarder vers l\'avenir avec espoir et détermination.',
          lyrics: '''[Verse]
Concrete jungle heartbeat strong
Where do I belong
Lost my way too many times
Heard those distant chimes

[Prechorus]
Shadows whisper my name
Fueling the flame

[Chorus]
I carry the flame
No I'm not the same
Every fall gave wings to fly
Power lives inside my mind
I carry the flame
No I'm not the same

[Verse 2]
Cracked pavement underfoot
Taking a new route
Scars tell stories untold
Brave and ever bold

[Bridge]
Sunrise paints the city gold
A new story to unfold
Breaking chains''',
        ),
      ],
    ),
    Album(
      id: 'a2',
      title: 'Fire of Gold',
      year: '2024',
      genre: 'Electronic / Synthwave',
      description:
          'Plongez dans une nuit électrisante avec des beats futuristes et des synthés rétro créés par l\'intelligence artificielle.',
      imagePath: 'asset/images/album2.jfif',
      gradientColors: ['#667eea', '#764ba2'],
      songs: [
        Song(
          id: 's2_1',
          title: 'Shape of me',
          duration: '4:33',
          genre: 'Full Song, pop rock',
          description: 'L\'énergie brute de la nuit urbaine en musique.',
          lyrics: '''[Intro]
[syncopated clean electric guitar riff, melodic bass, tight drum kit]

[Verse 1]
[male tenor vocals]
You traced my edges slow
Like a hand on fresh clay
I was hard to hold
Now I've bent your way
Your name in my mouth
Like a coin in my coat
I keep turning it over
Till I learn what it notes
Tell me who am I now
If I'm not where I started
You pulled me wide
Then you pulled me apart

[Chorus]
[brass section enters with staccato stabs]
Shaping me, shaping me
You left a mark on every line
Shaping me, shaping me
I wear your touch like a second skin
Shaping me, shaping me
I don't fit back where I began
Shaping me, shaping me
Look what love has made of me

[Verse 2]
[guitar riff continues, bass becomes more active]
Your fingerprints stay
On the glass I hold
And the way I laugh
Now in the stories I told
I used to stand still
Like a door in the rain
Now I move like water
When you say my name
Tell me who am I now
If I'm not where I started
You pulled me wide
Then you pulled me apart

[Chorus]
[full band with brass section]
Shaping me, shaping me
You left a mark on every line
Shaping me, shaping me
I wear your touch like a second skin
Shaping me, shaping me
I don't fit back where I began
Shaping me, shaping me
Look what love has made of me

[Bridge]
[drums drop to half-time feel, sustained guitar chords]
If I break, I bloom
If I bend, I stay
I'm not lost to you
I'm just changed

[Guitar Solo]
[bluesy clean electric guitar solo, brass accents]

[Chorus]
[high energy, brass section prominent]
Shaping me, shaping me
You left a mark on every line
Shaping me, shaping me
I wear your touch like a second skin
Shaping me, shaping me
I don't fit back where I began
Shaping me, shaping me
Look what love has made of me

[Outro]
[brass section melody, fading guitar riff]
Shaping me
Shaping me''',
        ),
        Song(
          id: 's2_2',
          title: 'Every touch',
          duration: '5:01',
          genre: 'contemporary heavy metal',
          description:
              'Des rêves colorés dans un monde de lumières artificielles.',
          lyrics: '''[Verse 1]
Late night, soft glow
Your body close, moving slow
No words, just feel
Everything between us real

Your hands, my skin
Let the silence pull me in
No past, no rush
Just us in this moment

[Pre-Chorus]
Every second, every move
Got me deeper into you

[Chorus]
Every touch, I feel your love
Running through my veins tonight
Every kiss, every rush
Got me lost inside your light

I don’t need no other world
When I’m close to you
Every touch, every breath
Feels like something true

[Verse 2]
Slow dance, no sound
Hearts beating loud right now
Your eyes hold mine
Like we’re frozen in time

No fear, no doubt
You’re the one I’m thinking ‘bout
Right here, right now
I don’t wanna come down


[Chorus]
Every touch, I feel your love
Running through my veins tonight
Every kiss, every rush
Got me lost inside your light

I don’t need no other world
When I’m close to you
Every touch, every breath
Feels like something true

guitar solo + adlibs

[Bridge – soft, space for vocal runs]
(Ooh…) don’t let go, stay right here
(Ooh…) everything just disappears
When your love is all around me

[Final Chorus – harmonies]
Every touch, I feel your love
Deeper than I ever knew
Every move, every rush
Got me falling into you

[Outro – guitar solo + adlibs]
Every touch…
(yeah… yeah…)
Stay with me…''',
        ),
        Song(
          id: 's3_2',
          title: 'Fire of Gold',
          duration: '3:47',
          genre: 'contemporary heavy rock',
          description: 'Les rythmes ancestraux qui traversent le temps.',
          lyrics: '''[Verse 1]
You came in quiet
With your hands full of rain
A broken-up jacket
And a grin like a flame

You laughed at my lockbox
Tapped on the door
Said, "Keep your old silver
I came here for more"

[Pre-Chorus]
And I felt it
Under my skin
One look from you
And the night gave in

[Chorus]
Fire of gold, fire of gold
Burning right through my cold
Fire of gold, fire of gold
You make the hard days fold
(oh, fire of gold)

[Verse 2]
We were up on the hilltop
With mud on our shoes
You told me your wild hope
I told you my bruises

Then you took my shaking
And turned it to light
Like a coin in the deep end
Pulled clean to the sky

[Pre-Chorus]
And I felt it
Under my skin
One touch from you
And the night gave in

[Chorus]
Fire of gold, fire of gold
Burning right through my cold
Fire of gold, fire of gold
You make the hard days fold
(oh, fire of gold)

( Soloing guitar)

[Bridge]
If I fall apart
You don't look away
You bend like a matchstick
And brighten the gray

Say my name again
Let the dark unwind
I was made of smoke
'Til you struck that line

[Final Chorus]
Fire of gold, fire of gold
Burning right through my cold
Fire of gold, fire of gold
You make the hard days fold
Fire of gold, fire of gold
Now I won't let you go
(oh, fire of gold)''',
        ),
        Song(
          id: 's3_3',
          title: 'Dead or Alive',
          duration: '4:52',
          genre: 'hard rock, contemporary rock',
          description: 'La vie qui coule comme un fleuve puissant.',
          lyrics: '''[Verse 1]
You left your boots by the door
Like you might come back for more
Cold coffee on the stove
Your name still in my throat

I check the hall every night
Half-expecting your light
But the house says what it knows
Only echoes and closed doors

[Pre-Chorus]
Tell me straight
Don’t let me hang
I need the truth
I need the damage

One small sign
One honest line
Are you gone for good
Or still somewhere in my mind

[Chorus]
Dead or alive
Say it right now
Dead or alive
Don’t leave me in doubt
Dead or alive
I need to know
(Dead or alive)
Are you coming back home

[Verse 2]
Your jacket’s still on the chair
Dust on the second stair
I keep the porch light on
Like you never could be gone

The phone stays face-down
I hear it when it sounds
My heart jumps hard and fast
Then it drops right through the ground

[Pre-Chorus]
Tell me straight
Don’t let me hang
I need the truth
I need the damage

One small sign
One honest line
Are you gone for good
Or still somewhere in my mind

[Chorus]
Dead or alive
Say it right now
Dead or alive
Don’t leave me in doubt
Dead or alive
I need to know
(Dead or alive)
Are you coming back home
(Soloing guitar)
[Bridge]
If you’re a shadow, stay away
If you’re breathing, say my name
I can take the ache
I can take the blame

But I can’t take
This in-between
That empty space
Between you and me

[Final Chorus]
Dead or alive
Say it right now
Dead or alive
Don’t leave me in doubt
Dead or alive
I need to know
(Dead or alive)
Are you coming back home

Dead or alive
I’m still here
Dead or alive
I’m still here
(Dead or alive)
Tell me now
Tell me now
Tell me now

Ending guitar fade''',
        ),
        Song(
          id: 's3_3',
          title: ' Carry On ',
          duration: '4:52',
          genre: 'contemporary R&B, soul ballad',
          description: 'La vie qui coule comme un fleuve puissant.',
          lyrics: '''[Verse 1]
You left the door half-open
I stood there with my hand on the frame
Old shoes by the mat
And your notes in the drawer, still the same

[Pre-Chorus]
I keep the kettle on
For a name that don't come back
But the night won't wait on me
So I take one step and that's that

[Chorus]
Carry on, carry on
I say it to myself
Carry on, carry on
When I need it most, I yell
(Carry on)
I can break, then begin
Carry on, carry on
Till my heart learns how to bend

[Verse 2]
Your mug by the sink
Still holds that crack in the side
I wash it twice a week
Like you might walk in tonight

[Pre-Chorus]
I keep the light on low
For a room you used to know
But the dark won't name me now
So I breathe in slow

[Chorus]
Carry on, carry on
I say it to myself
Carry on, carry on
When I need it most, I yell
(Carry on)
I can break, then begin
Carry on, carry on
Till my heart learns how to bend
( Soloing guitar)
[Bridge]
If I stand still
I turn to stone
If I move with this hurt
I can make it home
One small step
One hard prayer
I am not the wreck
I'm the one still there

[Final Chorus]
Carry on, carry on
I say it to myself
Carry on, carry on
When I need it most, I yell
(Carry on)
I can break, then begin
Carry on, carry on
Till my heart learns how to bend
Carry on, carry on
I hear my own voice say
(Carry on)
And I walk it out anyway''',
        ),
        Song(
          id: 's3_3',
          title: 'Like a Flame',
          duration: '4:52',
          genre: 'contemporary R&B ballad',
          description: 'La vie qui coule comme un fleuve puissant.',
          lyrics: '''[Verse 1]
You walked in slow
Carried that heat
Red on your sleeves
Dust on your feet

You looked at me
Like you knew my name
One touch later
I was not the same

[Pre-Chorus]
Now my pulse runs wild
When you get this close
I can feel that spark
Under all my clothes

Hold on a second
Don't let it fade
I'm leaning in
To that dangerous flame

[Chorus]
Like a flame, like a flame
You keep calling my name
(Like a flame)
Like a flame, like a flame
Burn me down, build me again

I can't look away
I can't play it safe
(Like a flame)
Like a flame, like a flame
Baby, pull me in

[Verse 2]
You left a mark
On my plain white shirt
A little smoke
Never did me worse

Now every room
Feels a little too small
'Cause when you smile
I lose it all

[Pre-Chorus]
Now my pulse runs wild
When you get this close
I can feel that spark
Under all my clothes

Hold on a second
Don't let it fade
I'm leaning in
To that dangerous flame

[Chorus]
Like a flame, like a flame
You keep calling my name
(Like a flame)
Like a flame, like a flame
Burn me down, build me again

I can't look away
I can't play it safe
(Like a flame)
Like a flame, like a flame
Baby, pull me in

[Bridge]
If I fall, I fall
Right into your hands
If I burn tonight
Let me understand

One kiss, one strike
And the whole world sways
I don't need forever
Just this blaze

[Final Chorus]
Like a flame, like a flame
You keep calling my name
(Like a flame)
Like a flame, like a flame
Burn me down, build me again

I can't look away
I can't play it safe
(Like a flame)
Like a flame, like a flame
Baby, pull me in

Like a flame, like a flame
I'm all in tonight
(Like a flame)
Like a flame, like a flame
Don't let go of the fire''',
        ),
        Song(
          id: 's3_3',
          title: 'Breathed in Once',
          duration: '4:52',
          genre: 'contemporary R&B, soul ballad',
          description: 'La vie qui coule comme un fleuve puissant.',
          lyrics: '''Soloing intro
[Verse]
Breathed in once
Held it in
For a long time
Then let it out slow
Like a tired balloon

[Prechorus]
What's the rush anyway
Where are we all going

[Chorus]
Breathed in once
Yeah
Breathed in once
That's enough for me
Breathed in once
See
Breathed in once
Wild and free

[Verse 2]
Sun came up today
Like it always does
A big orange ball
Rolling across the sky
No big deal
(Soloing guitar)
[Bridge]
They say live every moment
Like it's your last one
But what if I just wanna
Sit here and hum
A little tune to myself

[Chorus]
Breathed in once
Yeah
Breathed in once
That's enough for me
Breathed in once
See
Breathed in once
Wild and free

End Soloing fade''',
        ),
        Song(
          id: 's3_3',
          title: 'Fire of Gold(Bonus track)',
          duration: '4:52',
          genre: 'contemporary heavy rock',
          description: 'La vie qui coule comme un fleuve puissant.',
          lyrics: '''[Verse 1]
You came in quiet
With your hands full of rain
A broken-up jacket
And a grin like a flame

You laughed at my lockbox
Tapped on the door
Said, "Keep your old silver
I came here for more"

[Pre-Chorus]
And I felt it
Under my skin
One look from you
And the night gave in

[Chorus]
Fire of gold, fire of gold
Burning right through my cold
Fire of gold, fire of gold
You make the hard days fold
(oh, fire of gold)

[Verse 2]
We were up on the hilltop
With mud on our shoes
You told me your wild hope
I told you my bruises

Then you took my shaking
And turned it to light
Like a coin in the deep end
Pulled clean to the sky

[Pre-Chorus]
And I felt it
Under my skin
One touch from you
And the night gave in

[Chorus]
Fire of gold, fire of gold
Burning right through my cold
Fire of gold, fire of gold
You make the hard days fold
(oh, fire of gold)

( Soloing guitar)

[Bridge]
If I fall apart
You don't look away
You bend like a matchstick
And brighten the gray

Say my name again
Let the dark unwind
I was made of smoke
'Til you struck that line

[Final Chorus]
Fire of gold, fire of gold
Burning right through my cold
Fire of gold, fire of gold
You make the hard days fold
Fire of gold, fire of gold
Now I won't let you go
(oh, fire of gold)''',
        ),
        Song(
          id: 's3_3',
          title: 'Closed The Door',
          duration: '4:52',
          genre: 'contemporary R&B, soul ballad',
          description: 'La vie qui coule comme un fleuve puissant.',
          lyrics: '''[Verse 1]
You left your keys
in the bowl by the sink
I saw your scarf
on the back of the chair

I stood there long
with my hand on the frame
Then I breathed in once
and I turned away

[Pre-Chorus]
No big speech
No last look
Just a soft old click
And a heavy room

I said your name
to the wood
Then I let it go
Like I knew I should

[Chorus]
Closed the door, closed the door
I heard my heart hit the floor
Closed the door, closed the door
And I don't ask for more

(Closed the door)
(Closed the door)

[Verse 2]
Your mug stayed cold
By the cracked blue tile
The plant leaned left
Like it missed you too

I packed your shirt
In a paper bag
Folded up the days
I was mad at you

[Pre-Chorus]
No more porch light
No more wait
Just the dark on dark
Of a final choice

I shook once
Then I stood
And I walked away
Like I meant to good

[Chorus]
Closed the door, closed the door
I heard my heart hit the floor
Closed the door, closed the door
And I don't ask for more

(Closed the door)
(Closed the door)
( Soloing guitar)
[Bridge]
If you knock now
I might know the sound
But the latch is set
And the silence won

I saved my breath
For the open road
Not the same old hurt
Not the same old load

[Final Chorus]
Closed the door, closed the door
I heard my heart hit the floor
Closed the door, closed the door
And I don't ask for more

Closed the door, closed the door
That's the shape of what we were
Closed the door, closed the door
Now I carry what I learned

(Closed the door)
(Closed the door)
(Closed the door)''',
        ),
      ],
    ),
    Album(
      id: 'a3',
      title: 'Road Back Home',
      year: '2023',
      genre: 'Afrobeats / World',
      description:
          'Un hommage aux racines africaines, mêlant rythmes traditionnels et sons modernes dans une fusion unique.',
      imagePath: 'asset/images/album9.jfif',
      gradientColors: ['#11998e', '#38ef7d'],
      songs: [
        Song(
          id: 's3_1',
          title: 'Against The Door',
          duration: '4:15',
          genre: 'folk, ballad, acoustic storytelling',
          description: 'Un hymne à la terre qui nous a donné la vie.',
          lyrics: '''[Verse 1]
You said, “It’s late”
Keys in your hand
Shoes by the mat
Half-turned, you stand
Coffee gone cold
Phone on the floor
Every small silence
Feels like a war

[Chorus]
We’re pressed against the door
Holding what we’re fighting for
Too tired to stay, too scared to leave
Breathing in the spaces in between
Hands shaking, hearts are sore
Still we’re leaning into more
If we’re gonna fall, then let’s be sure
Right here
Against the door

[Verse 2]
Your jacket waits
Hung on my chair
Ticket stubs, takeout
Proof you were here
You say my name
Like it might break
Like one wrong word
Is all it takes

[Chorus]
We’re pressed against the door
Holding what we’re fighting for
Too tired to stay, too scared to leave
Breathing in the spaces in between
Hands shaking, hearts are sore
Still we’re leaning into more
If we’re gonna fall, then let’s be sure
Right here
Against the door

[Bridge]
Do we lock it
Or let it swing? (oh)
Is this ending
Or just the sting?
If you turn the handle
Promise me one thing
Don’t forget the way
My voice would ring your name
Solo guitar 
[Chorus]
We’re pressed against the door
Holding what we’re fighting for
Too tired to stay, too scared to leave
Breathing in the spaces in between
Hands shaking, hearts are sore
Still we’re leaning into more
If we’re gonna fall, then let’s be sure
One step
From the floor
Hearts caught
Against the door''',
        ),
        Song(
          id: 's3_1',
          title: 'Like a Dream',
          duration: '4:15',
          genre: 'folk, acoustic ballad',
          description: 'Un hymne à la terre qui nous a donné la vie.',
          lyrics: '''[Verse]
I used to call you late at night
I used to take your hand in mine
Now you go out with him
Say you're just friends
But that don't sit right
And now I
I can't get you off my mind

[Chorus]
You say that he loves you like I do
But that's not true
I love you like a dream
Like a dream
You say that he loves you like I do
But that's not true
I love you like a dream
Like a dream

[Verse 2]
So what are we gonna do?
Can't you tell me the truth?
You're still coming to me
You're still wanting me
And if you still wanna be
If you still wanna be
And if you still wanna be with me

[Chorus]
You say that he loves you like I do
But that's not true
I love you like a dream
Like a dream
You say that he loves you like I do
But that's not true
I love you like a dream
Like a dream
SOLO GUITAR
[Bridge]
(Oh, yeah)
He loves you like I do
That's not true
I love you like a dream
(Like a dream)
[Outro]
I love you like a dream
I love you like a dream
He loves you like I do
That's not true
I love you like a dream''',
        ),
        Song(
          id: 's3_1',
          title: 'Summer Rain',
          duration: '4:15',
          genre: 'folk, acoustic ballad',
          description: 'Un hymne à la terre qui nous a donné la vie.',
          lyrics: '''[Verse 1]
You showed up quiet
End of May
Bare feet on gravel
Laugh in the driveway
You said, “I missed you”
Like it was plain
Coffee on your sweatshirt
Smelled like home again

[Chorus]
You hit me like summer rain
Warm on my skin, then gone again
So sudden, I forgot the ache
Till every street felt washed and changed
You hit me like summer rain
Soft on the roof, you said my name
I didn’t know how dry I’d been
Till you came rushing in

[Verse 2]
Windows fogging
Movie paused
Your head on my shoulder
Breathing slow, that was all
Outside, the thunder
Talked to the trees
You traced a circle
Right where my heart beats
Solo guitar 
[Chorus]
You hit me like summer rain
Warm on my skin, then gone again
So sudden, I forgot the ache
Till every street felt washed and changed
You hit me like summer rain
Soft on the roof, you said my name
I didn’t know how dry I’d been
Till you came rushing in''',
        ),
        Song(
          id: 's3_1',
          title: 'Where Do I Go',
          duration: '4:15',
          genre: 'folk, acoustic ballad, waltz',
          description: 'Un hymne à la terre qui nous a donné la vie.',
          lyrics: '''[Verse 1]
Packed all my worries
In the back of my mind
Took one last look
At the place I’m leaving behind

Street signs blur
But the questions stay
Every road I pass
Feels like it’s calling my name

[Chorus]
Where do I go
When I don’t know myself
When every map
Is gathering dust on the shelf
If home is more
Than walls and windows
Tell me, tell me
Where do I go

[Verse 2]
Friends say I’m lucky
Got the world at my feet
But the choices echo
Louder than my heartbeat

Scroll through my memories
Like a late-night show
Faces fade to static
Still I can’t let go

[Chorus]
Where do I go
When I don’t know myself
When every map
Is gathering dust on the shelf
If home is more
Than walls and windows
Tell me, tell me
Where do I go

[Bridge]
Is it you in a small cafe
Laughing at things I say
Is it me on a midnight train
Learning to love my own name
Solo guitar 
[Chorus]
Where do I go
When I don’t know myself
When every map
Is gathering dust on the shelf
If home is more
Than walls and windows
Maybe, maybe
I’m where I go''',
        ),
        Song(
          id: 's3_1',
          title: 'Breathing',
          duration: '4:15',
          genre: 'folk, ballad, acoustic storytelling',
          description: 'Un hymne à la terre qui nous a donné la vie.',
          lyrics: '''[Verse 1]
Count to four
On my floor
Paint chips, sunset
Cat hair on my sweater

[Chorus]
I’m breathing
In and out, it’s something
Tiny proof I’m still here
I’m breathing
Name the colors, feel the ceiling
Let the simple air
Pull me clear

[Verse 2]
Phone face down
Crowded sound
Dirty dishes
Half‑awake wishes
Solo guitar 
[Chorus]
I’m breathing
In and out, it’s something
Tiny proof I’m still here
I’m breathing
Name the colors, feel the ceiling
Let the simple air
Pull me clear (oh yeah)''',
        ),
        Song(
          id: 's3_1',
          title: 'The Way',
          duration: '4:15',
          genre: 'folk, ballad, waltz',
          description: 'Un hymne à la terre qui nous a donné la vie.',
          lyrics: '''[Verse]
Drift into the night
Got a sweet delight
Got the motion right
Meet me at the border
In a Porsche Panamera

[Pre-Chorus]
Follow
Follow me

[Chorus]
This is the way it goes
You got the way to go
I'll never say "I'm sorry"
Never say "I'm sorry"
SOLO GUITAR 

[Verse 2]
You got a sweet delight
We do this every night
We always get it right
All you want
I want it
I got it
Come and get it

[Pre-Chorus]
Follow
Follow me

[Chorus]
This is the way it goes
You got the way to go
I'll never say "I'm sorry"
Never say "I'm sorry"''',
        ),
        Song(
          id: 's3_1',
          title: 'To Know',
          duration: '4:15',
          genre: 'folk, acoustic ballad, singer-songwriter',
          description: 'Un hymne à la terre qui nous a donné la vie.',
          lyrics: '''[Verse]
Every story
Got two sides
And the truth
They say
Is in between
But I wanna know
If you're gonna stay with me

[Pre-Chorus]
So hold me close

[Chorus]
Tell me
Do you love me?
Say it nice and slow
I wanna know
Ooh
And tell me
If you're leavin'
Give me time to go
I wanna know
SOLO GUITAR
[Verse 2]
Every minute
Feels like hours
But I wait for you
Like a dream
And I wanna know
If you're comin' back to me

[Pre-Chorus]
So hold me close

[Chorus]
And tell me
Do you love me?
Say it nice and slow
I wanna know
Ooh
And tell me
If you're leavin'
Give me time to go
I wanna know
Ooh
And tell me
If you're leavin'
Give me time to go
I wanna know''',
        ),
        Song(
          id: 's3_1',
          title: 'Never Say I\'m Sorry',
          duration: '4:15',
          genre: 'folk, acoustic ballad, singer-songwriter',
          description: 'Un hymne à la terre qui nous a donné la vie.',
          lyrics: '''[Verse]
You caught me at a bad time
At least I gave you something you can believe
You knew it was a thin line
The hell you did
And it was hell indeed

[Pre-Chorus]
I want to know
Who told you so
I want to know
Who told you so

[Chorus]
I will never say I'm sorry
If you think you're gonna hear it
You will not
Not from me
Not from me
I will never say I'm sorry
If you think you're gonna hear it
You will not
Not from me
Not from me
[Verse 2]
I only lied to hurt you
Don't act like I was fooling myself
I only lied to hurt you
You're not a fool
And you knew it well

[Pre-Chorus]
I want to know
Who told you so
I want to know
Who told you so

[Chorus]
I will never say I'm sorry
If you think you're gonna hear it
You will not
Not from me
Not from me
I will never say I'm sorry
If you think you're gonna hear it
You will not
Not from me
Not from me
[Bridge]
I will never say I'm sorry
I will never say I'm sorry
I will never say I'm sorry
I will never say I'm sorry
SOLO GUITAR
[Chorus]
I will never say I'm sorry
If you think you're gonna hear it
You will not
Not from me
Not from me
I will never say I'm sorry
If you think you're gonna hear it
You will not
Not from me
Not from me
I will never say I'm sorry
If you think you're gonna hear it
You will not
Not from me
Not from me
I will never say I'm sorry
If you think you're gonna hear it
You will not
Not from me
Not from me''',
        ),
        Song(
          id: 's3_1',
          title: 'Go Nowhere',
          duration: '4:15',
          genre: 'indie folk, folk ballad, cinematic folk',
          description: 'Un hymne à la terre qui nous a donné la vie.',
          lyrics: '''[Verse 1]
Everything I want
Is on the other side of fear
Everything I want is over there
Everything I want
Is on the other side of fear
But I go nowhere
I go nowhere
I go nowhere
I go nowhere

[Chorus]
You say that I'm a loser
And it's hard to disagree
'Cause I got nothing but potential
But potential ain't worth anything
But I just want you to love me
And I just want to believe
'Cause I got nothing but potential
But potential ain't worth anything

[Verse 2]
Everything I want
Is on the other side of fear
Everything I want is over there
Everything I want
Is on the other side of fear
But I go nowhere
I go nowhere
I go nowhere
I go nowhere

[Chorus]
You say that I'm a loser
And it's hard to disagree
'Cause I got nothing but potential
But potential ain't worth anything
But I just want you to love me
And I just want to believe
'Cause I got nothing but potential
But potential ain't worth anything
solo guitar
[Outro]
But I go nowhere
I go nowhere
I go nowhere
I go nowhere''',
        ),
        Song(
          id: 's3_1',
          title: 'Road Back Home',
          duration: '4:15',
          genre: 'folk, acoustic ballad, singer-songwriter',
          description: 'Un hymne à la terre qui nous a donné la vie.',
          lyrics: '''[Verse 1]
Missed the last turn off in August
Chased a pay check past the pines
Coffee cups and crumpled maps
Living on highway signs
Your sweater in the backseat
Still smells like summer rain
Every mile I drive alone
Says your name

[Chorus]
I’m on the road back home
Headlights cutting through the unknown
Every wrong turn
Every bruise I’ve owned
Leads me on this road back home
I left as a boy made of stone
Now I’m soft enough to know
Where I belong
Is the road back home

[Verse 2]
Saw my reflection in a window
Didn’t like the man I saw
Heavy eyes, empty knuckles
Always ready for a war
So I called my mother crying
She just laughed and said, “you’re fine
The door is open like it’s always been
Take your time”
Solo guitar 
[Chorus]
I’m on the road back home
Headlights cutting through the unknown
Every wrong turn
Every bruise I’ve owned
Leads me on this road back home
I left as a boy made of stone
Now I’m soft enough to know
Where I belong
Is the road back home

[Bridge]
Maybe grace is just a gravel drive
Porch light on in the middle of the night
I don’t need the answers, I just need your eyes
Saying, “it’s alright, it’s alright” (it’s alright)

[Chorus]
I’m on the road back home
Headlights cutting through the unknown
Every wrong turn
Every bruise I’ve owned
Leads me on this road back home
I left as a boy made of stone
Now I’m soft enough to know
Where I belong
Is the road back home''',
        ),
      ],
    ),
    Album(
      id: 'a4',
      title: 'The Kingdom',
      year: '2023',
      genre: 'Indie / Lo-fi',
      description:
          'Des moments de contemplation tranquille, des mélodies douces pour les nuits solitaires et les matins pensifs.',
      imagePath: 'asset/images/album5.jfif',
      gradientColors: ['#4facfe', '#00f2fe'],
      songs: [
        Song(
          id: 's4_1',
          title: 'The Kingdom Within',
          duration: '3:22',
          genre: 'modern acoustic jazz folk',
          description: 'La mélancolie de la pluie d\'automne sur la fenêtre.',
          lyrics: '''Verse 1
I searched the mountains high
I crossed the restless sea
Looking for a holy place
To bring my soul some peace

But in the silence of the night
A whisper came so slow
“The kingdom you are seeking
Has always been close”

Chorus
The Kingdom of God
Lives deep inside
Not made of stone
Not built by pride

A quiet flame
A sacred light
Living softly in the soul tonight

Verse 2
No throne of gold remains
No earthly crown can stay
But love becomes eternal
When the heart learns how to pray

Every fear begins to fade
Every shadow loses hold
When heaven starts awakening
Inside the human soul

Bridge
Closer than breathing
Softer than the rain
A doorway made of silence
Calling me again

Final Chorus
The Kingdom of God
Lives deep inside
Hidden like a seed
Waiting for the light

And every broken part of me
Slowly comes alive
Through the sacred mystery inside''',
        ),
        Song(
          id: 's4_2',
          title: 'Mystic Death',
          duration: '2:58',
          genre: 'acoustic jazz, jazz folk, singer-songwriter',
          description: 'La douceur d\'un matin calme avec une tasse de café.',
          lyrics: '''[Verse 1]
Something in me had to fall
Quiet like the evening rain
All the pride I used to hold
Slowly faded into flame

[Chorus]
This mystic death
Opened up my soul
Losing who I was before
To become something whole

[Verse 2]
In the silence of the night
I could hear the old man cry
Every fear began to fade
As another self arose inside

[Bridge]
Not the death of flesh and bone
But the shadows of the mind
A doorway through the dark
Where the deeper light can shine

[Final Chorus]
This mystic death
Brought my spirit home
Now the kingdom softly lives
Deep within my soul
''',
        ),
        Song(
          id: 's4_2',
          title: 'Living In My Soul',
          duration: '2:58',
          genre: 'folk, ballad, intimate acoustic',
          description: 'La douceur d\'un matin calme avec une tasse de café.',
          lyrics: '''[Verse 1]
Morning light through the window slow
Dust and shadows softly glow
I used to run so far from home
Now I feel it in my soul

[Chorus]
There’s a light living in my soul
Keeping me warm when the nights grow cold
Through every fear, through every road
There’s a light living in my soul

[Verse 2]
Every scar and every pain
Falling down like summer rain
Something gentle pulls me close
Whispers low, “you’re not alone”

[Bridge]
I don’t need a crown of gold
To feel heaven near
Love becomes a quiet song
Only the heart can hear

[Final Chorus]
There’s a light living in my soul
Stronger than the world I know
And even when the darkness calls
That little light still glows

''',
        ),
        Song(
          id: 's4_2',
          title: 'Quite',
          duration: '2:58',
          genre: 'waltz, jazz-folk, acoustic ballad',
          description: 'La douceur d\'un matin calme avec une tasse de café.',
          lyrics: '''[Verse 1]
I was looking far away
For a place to rest my soul
Then I heard a quiet voice
Saying, “you are already home”

[Chorus]
There’s a quiet kingdom
Living in my heart
Even in the darkness
It never falls apart

No silver, no gold
Nothing left to hide
Just a little light
Burning deep inside

[Verse 2]
When the world becomes too loud
And the night won’t let me sleep
I close my eyes and breathe
And feel the silence speak

[Bridge]
Love is not so far
Truth is not a road
Everything I needed
Was already close

[Final Chorus]
There’s a quiet kingdom
Living in my soul
Every broken piece of me
Is slowly becoming whole

And though the rain may fall
And tears may fill my eyes
There’s a little flame
Still alive inside
''',
        ),
        Song(
          id: 's4_2',
          title: 'The Fire Within',
          duration: '2:58',
          genre: 'acoustic jazz, jazz folk',
          description: 'La douceur d\'un matin calme avec une tasse de café.',
          lyrics: '''[Verse 1]
I used to think hell was far away
Some distant place beyond the sky
But every time I lost myself
I felt the fire burn inside

Fear became a prison wall
Anger turned the key
Every shadow that I fought
Was living inside me

[Chorus]
Hell is a lonely mind
A heart without the light
A soul that cannot breathe
In the middle of the night

[Verse 2]
Every shadow that I fought
Was living inside me
Fear became a prison wall
Anger turned the key

[Solo]
Soloing sax

[Bridge]
Then a quiet voice said low
“Peace begins within”
And slowly all the darkness
Started growing thin

[Final Chorus x2]
Hell is not a place below
It’s the pain we hold too long
But love can reach the deepest soul
And turn the fire into song

Hell is not a place below
It’s the pain we hold too long
But love can reach the deepest soul
And turn the fire into song

''',
        ),
        Song(
          id: 's4_2',
          title: 'Kingdom Inside',
          duration: '2:58',
          genre: 'jazz folk, acoustic ballad',
          description: 'La douceur d\'un matin calme avec une tasse de café.',
          lyrics: '''[Verse 1]
There’s a quiet room behind my eyes
Where the noise of the world grows thin
No golden walls, no crown to hide
Just a light that burns within

I walked through cities made of stone
Searching for a sacred sign
Till silence whispered soft and low
“The kingdom lives inside”

[Chorus]
Oh, the kingdom inside
No throne, no walls, no pride
Just a river running deep
Where the broken spirit sleeps
And every road I tried to find
Led me back to what was mine
A little flame the dark can’t hide
The kingdom inside

[Verse 2]
I have worn the weight of doubt
Like an old coat in the rain
But every scar and every fall
Only called me back again

Now the night feels less alone
And the shadows pass me by
Cause somewhere underneath it all
A quiet heaven shines

[Bridge]

Not above the stars
Not beyond the sea
Closer than my breathing
Living here in me

[Final Chorus]
Oh, the kingdom inside
Soft as midnight tides
Every tear becomes a door
To a peace worth waiting for

And though the world may change with time
There’s one truth I can’t deny
No darkness can erase the light
Of the kingdom inside

[Outro]
Mm… the kingdom inside
Still alive… inside…

''',
        ),
        Song(
          id: 's4_2',
          title: 'Mustard Seed',
          duration: '2:58',
          genre: 'modern acoustic jazz folk',
          description: 'La douceur d\'un matin calme avec une tasse de café.',
          lyrics: '''[Verse 1]
Small like a mustard seed
Quiet in the ground
Nobody could see the life
Waiting to come out

[Chorus]
Like a mustard seed
Growing secretly
Little faith inside the dark
Still becomes a tree

[Verse 2]
Wind may bend the leaves
Rain may hide the sun
But the roots keep holding on
Till the spring will come

[Bridge]
Even the smallest light
Can break the longest night

[Final Chorus]
Like a mustard seed
Living inside me
Something small can still become
More than eyes can see

''',
        ),
        Song(
          id: 's4_2',
          title: 'Through Christ',
          duration: '2:58',
          genre: 'acoustic jazz, jazz folk',
          description: 'La douceur d\'un matin calme avec une tasse de café.',
          lyrics: '''[Verse 1]
I was lost in the night
Trying to find my way
Carrying all my fears
Till I heard Your name

[Chorus]
I came through Christ
Back into the light
When my soul was tired and weak
Love was waiting there for me

[Verse 2]
Every road I walked alone
Every tear I tried to hide
You were standing in the dark
With open arms so wide
Bridge
Not by power
Not by pride
Only grace
Brought me back to life

[Final Chorus]
I came through Christ
Found a peace inside
Now the shadows lose their hold
There’s a fire in my soul



''',
        ),
        Song(
          id: 's4_2',
          title: 'Inside of Me',
          duration: '2:58',
          genre: 'acoustic jazz, fingerstyle, jazz folk',
          description: 'La douceur d\'un matin calme avec une tasse de café.',
          lyrics: '''[Verse 1]
I was searching everywhere
Trying to find some peace
Then I heard a quiet voice
Living inside of me

[Chorus]
Deep inside of me
There’s a light I cannot see
When the world becomes too cold
It keeps living in my soul

[Verse 2]
Every fear, every scar
Every night alone
Something softly calls my heart
Saying “you are home”

[Bridge]
Not so far away
Not beyond the sky
Everything I needed
Was already mine

[Final Chorus]
Deep inside of me
There’s a quiet melody
And no darkness in this world
Can take that light from me

''',
        ),
        Song(
          id: 's4_2',
          title: 'State of Fire',
          duration: '2:58',
          genre: 'acoustic jazz, jazz folk',
          description: 'La douceur d\'un matin calme avec une tasse de café.',
          lyrics: '''[Verse 1]
I walked through rooms without a light
Carrying shadows in my mind
Every fear became a chain
Every wound a hidden fire

[Chorus]
The real hell
Is not below
Not a distant place
Where lost souls go

It lives inside
A restless mind
When love and peace are left behind

[Verse 2]
Anger burned like desert heat
Pride kept pulling at my soul
I was standing in the flames
Even while the world looked whole

[Bridge]
Then silence came
Like falling rain
And showed me where
The fire began

[Final Chorus]
The real hell
Is a state inside
Where hope disappears
And the spirit hides

But even there
A light can start
And slowly heal the broken heart



''',
        ),
      ],
    ),
    Album(
      id: 'a5',
      title: 'Cold Without You',
      year: '2024',
      genre: 'Rock / Metal',
      description:
          'Une explosion sonore intense avec des guitares puissantes et des rythmes qui font trembler les murs.',
      imagePath: 'asset/images/album6.jfif',
      gradientColors: ['#f093fb', '#f5576c'],
      songs: [
        Song(
          id: 's5_1',
          title: 'Cold Without You',
          duration: '4:05',
          genre: 'modern blues, electric blues',
          description: 'La puissance brute du tonnerre en musique.',
          lyrics: '''[Verse 1]

Woke up in the dark, your side still cold
Coffee on the table… but it don’t feel like home
Your shadow on the wall, yeah it still won’t fade
I’m talkin’ to your silence like it’s gonna say my name

[(soft, broken tone… stretch “ho-o-ome”)]

[Pre-Chorus]

I gave you my nights… my truth, my soul
Now I’m left with echoes I can’t control

[Chorus (Hook 🔥)]

I gave you my fire… you left me in the cold
(fi-i-i-ire… co-o-old)
Now every flame inside me’s burning out too slow
I tried to hold you… but you slipped through my hands
Now I’m just a broken man… doing the best I can

[Verse 2]

Your perfume still lingers in the midnight air
Got your name on my lips… but you’re not there
I play that same old song we used to know
But every note just cuts deeper than before

[(add slight vocal crack on “there”)]

[Pre-Chorus]

I gave you my heart… no place to hide
Now it’s bleeding in the quiet of the night

[Chorus (Hook 🔥)]

I gave you my fire… you left me in the cold
(fi-i-i-ire… co-o-old)
Now every flame inside me’s burning out too slow
I tried to hold you… but you slipped through my hands
Now I’m just a broken man… doing the best I can

[Bridge (Stripped + Emotional)]

Tell me… was it ever real?
Or just a game I couldn’t feel…
I built my world around your love
Now I’m lost… and that ain’t enough

[(pause… then guitar solo 🎸)]

[Guitar Solo Section 🎸]

– slow bends
– crying vibrato
– call-and-response with vocal adlibs
(“oh no… don’t go…”)

[Final Chorus (Big Emotion)]

I gave you my fire… you left me in the cold
(fi-i-i-ire… co-o-old, stronger)
Now every flame inside me’s losing all control
I tried to save us… but you walked away
Now I’m just a memory… fading into gray

[Outro (Soft, fading)]

Yeah… I gave you my fire…
Now I’m cold… alone…

''',
        ),
        Song(
          id: 's5_2',
          title: 'Your Hands On me',
          duration: '5:18',
          genre: 'blues rock, electric blues, gritty blues',
          description: 'La force indomptable de l\'acier et du feu.',
          lyrics: '''[Verse 1]
Your thumb at my waist
Like a match in rain
You trace my name
On the hem of my jeans
I lean in slow
You pull me close
That look on your face
Says stay right here

[Pre-Chorus]
Don't say a word
Just come a little nearer
My heart kicks hard
When your breath gets clearer
Hold that line
Don't let go yet
I'm almost yours
And you know it

[Chorus]
Your hands on me
Don't move, don't move
Your hands on me
I like that groove
Say my name
Then pull me through
Your hands on me
That's all I need from you

[Verse 2]
Late in the dark
By the grocery bags
You find my hand
And you hold it back
A little shake
A little spark
Now the whole room knows
What we are

[Pre-Chorus]
Don't say a word
Just come a little nearer
My heart kicks hard
When your breath gets clearer
Hold that line
Don't let go yet
I'm almost yours
And you know it

[Chorus]
Your hands on me
Don't move, don't move
Your hands on me
I like that groove
Say my name
Then pull me through
Your hands on me
That's all I need from you

[Bridge]
[Soft, half-time]
If the world goes cold
Let it watch us here
One touch says it all
No need for fear
I fall so easy
When you stay this close
Keep that same sweet hold
And don't let go

[Chorus]
Your hands on me
Don't move, don't move
Your hands on me
I like that groove
Say my name
Then pull me through
Your hands on me
That's all I need from you''',
        ),
        Song(
          id: 's5_3',
          title: "Don't Make Me",
          duration: '3:44',
          genre: 'electric blues, blues-rock,',
          description: 'La rébellion contre l\'injustice et l\'oppression.',
          lyrics: '''[Verse 1]
You got that look again
Hands on the door
Like you already know
What I came here for

You talk real sweet
Then you twist the knife
Keep pushing me back
Then you pull me tight

[Pre-Chorus]
I'm trying to stay cool
Trying to bite my tongue
But you keep circling
'Round and 'round, no run

One more step, baby
And I might go wild
You know exactly
How to break my style

[Chorus]
Don’t make me
Don’t make me
Say what I mean

Don’t make me
Don’t make me
Fall on my knees

You got that key
You got that key
To my whole chest

Don’t make me
Don’t make me
Want you like this

[Verse 2]
Cup in your hand
Shade on your face
Act like you're leaving
Then you stay in place

I read your moves
Like a scratched-up sign
You keep the worst parts
Right on the line

And I keep thinking
I should walk away
But you smile once
And I’m here to stay

[Pre-Chorus]
I'm trying to stay cool
Trying to bite my tongue
But you keep circling
'Round and 'round, no run

One more step, baby
And I might go wild
You know exactly
How to break my style

[Chorus]
Don’t make me
Don’t make me
Say what I mean

Don’t make me
Don’t make me
Fall on my knees

You got that key
You got that key
To my whole chest

Don’t make me
Don’t make me
Want you like this

[Bridge]
[Breakdown]
If I touch your hand
It’s all over then
If I say your name
I’m back again

[Whispered]
Don’t push
Don’t push

[Final Chorus]
Don’t make me
Don’t make me
Say what I mean

Don’t make me
Don’t make me
Fall on my knees

You got that key
You got that key
To my whole chest

Don’t make me
Don’t make me
Want you like this

Don’t make me
Don’t make me
Say what I mean

Don’t make me
Don’t make me
I can’t resist

You got that key
You got that key
To my whole chest

Don’t make me
Don’t make me
Want you like this''',
        ),
        Song(
          id: 's5_3',
          title: "Hush On the Door",
          duration: '3:44',
          genre: 'blues rock, electric blues',
          description: 'La rébellion contre l\'injustice et l\'oppression.',
          lyrics: '''[Verse 1]
You stand in the frame
Keys still in your hand
I see that look
You don’t need to explain
The clock ticks hard
But I don’t care
You came too far
To lose it here

[Pre-Chorus]
So hold that thought
Let it fade
Let the floorboards keep
What we can’t say
I’m right here now
That’s enough
We can let the silence
Do the work

[Chorus]
Don’t say a word
(Don’t say a word)
Stay right here
(Stay right here)
Don’t say a word
(Don’t say a word)
I know, I know
What this is

[Verse 2]
Your coat on the chair
My name on your lips
But you bite it back
At the edge of it
The room gets small
Then soft again
Your hand in mine
Like it wants to win

[Pre-Chorus]
So hold that thought
Let it sink
No more midnight speeches
No more brink
I’m right here now
That’s enough
We can let the silence
Do the work

[Chorus]
Don’t say a word
(Don’t say a word)
Stay right here
(Stay right here)
Don’t say a word
(Don’t say a word)
I know, I know
What this is

[Bridge]
Let your eyes talk
Let them shake
We’ve both got scars
That don’t need names
If it breaks us open
Let it be
Not every truth
Needs a plea

[Final Chorus]
Don’t say a word
(Don’t say a word)
Stay right here
(Stay right here)
Don’t say a word
(Don’t say a word)
I know, I know
What this is
Don’t say a word
(Don’t say a word)
Pull me close
And let it live''',
        ),
        Song(
          id: 's5_3',
          title: "Ain't No Light",
          duration: '3:44',
          genre: 'Gospel, Contemporary',
          description: 'La rébellion contre l\'injustice et l\'oppression.',
          lyrics: '''[Verse 1]

Streetlights flicker… on this empty road
Your voice in my head… but your heart is gone
I tried to be strong… tried to play it cool
But loving you, baby… broke every rule

(stretch “roo-o-oad”, soft rasp)

[Pre-Chorus]

Now I’m talking to shadows… calling your name
But the silence don’t answer… it just brings pain

[Chorus (Hook 🔥)]

Ain’t no light… since you walked away
(ai-i-in’t no li-i-ight)
Every night feels darker than the day
I gave you love… you gave me goodbye
Now I’m drowning in tears I can’t deny

[Verse 2]

Your picture still hanging… by my bed
But the girl in that frame… she’s already dead
Not the body… but the love we knew
Now I’m just a stranger… missing you

(vocal crack on “dead”)

[Pre-Chorus]

I keep chasing memories… through the night
But they fade like smoke… out of sight

[Chorus (Hook 🔥)]

Ain’t no light… since you walked away
(ai-i-in’t no li-i-ight)
Every night feels darker than the day
I gave you love… you gave me goodbye
Now I’m drowning in tears I can’t deny

[Bridge (Deep + Slow)]

Tell me… did you ever care?
Or was I just… a cross you couldn’t bear?
I gave my soul… piece by piece
Now all I want… is a little peace

[Bridge (Deep + Slow)]

Tell me… did you ever care?
Or was I just… a cross you couldn’t bear?
I gave my soul… piece by piece
Now all I want… is a little peace

[Guitar Break 🎸]

(slow crying bends, long sustain, empty space…)

[Final Chorus (More Power)]

Ain’t no light… since you walked away
(stronger, more pain)
Every breath feels heavier each day
I gave you truth… you gave me lies
Now I’m lost in the dark… with these broken nights

[Outro (Fade)]

Yeah… ain’t no light…
Just me… and goodbye…''',
        ),
        Song(
          id: 's5_3',
          title: "Crying bends",
          duration: '3:44',
          genre: 'blues, electric blues, slow blues',
          description: 'La rébellion contre l\'injustice et l\'oppression.',
          lyrics: '''[Verse 1]
I woke up this mornin’, heart heavy like rain
Yeah, I woke up this mornin’, got pain I can’t explain
You left me in silence… now I’m callin’ your name

[Verse 2]
Got my guitar cryin’, sayin’ things I can’t say
Yeah, my guitar keeps cryin’, every night and every day
If love was a river… you let me drift away

[🎸 Guitar Solo (crying bends, slow vibrato)]

[Verse 3]
Now the night feels colder, even whiskey don’t burn
Yeah, the night feels colder, got no place to turn
If you ever need me… girl, I’ll still return

[Outro]
(soft, spoken)
Some loves don’t die… they just fade in blue…''',
        ),
        Song(
          id: 's5_3',
          title: "Pull Me Tight",
          duration: '3:44',
          genre: 'blues, electric blues, soul blues',
          description: 'La rébellion contre l\'injustice et l\'oppression.',
          lyrics: '''[Verse 1]
Your hands on my waist
Like they know the way
I been out in the cold
You melt that look away
My shirt still smells like rain
From the walk to your door
You say one little thing
And I want you more

[Pre-Chorus]
Hold me like that
Don't let go now
Heart on your sleeve
I'm falling somehow
I lean into you
Like it's all I know
One little pull
And I lose control

[Chorus]
Pull me tight
Pull me tight
Don't leave this side
Pull me tight
Pull me tight
Till the morning light
Your arms, my home
My heart says stay
Pull me tight
And don't pull away (pull me tight)

[Verse 2]
Your thumb on my chin
When I try to talk
That smile hits me hard
Like a slow clean shock
We could leave the room
Let the whole world wait
Just keep that same grip
And call my name

[Pre-Chorus]
Hold me like that
Don't let go now
Heart on your sleeve
I'm falling somehow
I lean into you
Like it's all I know
One little pull
And I lose control

[Chorus]
Pull me tight
Pull me tight
Don't leave this side
Pull me tight
Pull me tight
Till the morning light
Your arms, my home
My heart says stay
Pull me tight
And don't pull away (pull me tight)

[Bridge]
If the night runs thin
If the floor falls out
I still know your touch
Can turn me around
One small step
Then you're close again
And I breathe you in
Like oxygen

[Final Chorus]
Pull me tight
Pull me tight
Don't leave this side
Pull me tight
Pull me tight
Till the morning light
Your arms, my home
My heart says stay
Pull me tight
And don't pull away (pull me tight)''',
        ),
        Song(
          id: 's5_3',
          title: "Hold Me Close",
          duration: '3:44',
          genre: 'blues, jazz, ballad',
          description: 'La rébellion contre l\'injustice et l\'oppression.',
          lyrics: '''[Verse 1]
Late train, empty seat
Your hand finds mine
Cold glass, tired eyes
Still feel you shine
I been bracing for the fall
You make it hard to run
When you say my name like that
I come undone

[Pre-Chorus]
So stay right here
Don’t let go
I need your arms
I need you close

[Chorus]
Hold me close, hold me close
Don’t let the world get in
Hold me close, hold me close
Till my heart learns how to breathe again
Hold me close, hold me close
I’m safe when you stay near
Hold me close, hold me close
Make this storm disappear

[Verse 2]
Your hoodie on my floor
Your shoes by the door
Little things you leave behind
I keep wanting more
When the night gets loud and mean
You pull me back to you
One slow kiss, one honest look
And I know what to do

[Pre-Chorus]
So stay right here
Don’t let go
I need your arms
I need you close

[Chorus]
Hold me close, hold me close
Don’t let the world get in
Hold me close, hold me close
Till my heart learns how to breathe again
Hold me close, hold me close
I’m safe when you stay near
Hold me close, hold me close
Make this storm disappear

[Bridge]
If I shake, if I break
Keep me in your hands
If I drift too far away
Pull me back again
No more running, no more fear
Only this tonight
Your chest, my name
And the whole room gone quiet

[Chorus]
Hold me close, hold me close
Don’t let the world get in
Hold me close, hold me close
Till my heart learns how to breathe again
Hold me close, hold me close
I’m safe when you stay near
Hold me close, hold me close
Make this storm disappear''',
        ),
        Song(
          id: 's5_3',
          title: "Broken man",
          duration: '3:44',
          genre: 'blues, jazz, ballad',
          description: 'La rébellion contre l\'injustice et l\'oppression.',
          lyrics: '''[Verse 1]
I came home with a torn-up sleeve
Dust on my boots, no place to leave
Mama said, boy, where'd you go
I said nowhere she should know

[Verse 2]
There's a crack in the bathroom glass
Says I'm somebody from my past
My ring still hangs on a nail
But the promise in my pocket failed

[Pre-Chorus]
And I laugh too loud
At a half-full cup
Try to stand my ground
But I come undone

[Chorus]
I'm a broken man
(I'm a broken man)
Hold me if you can
(Hold me if you can)
I still burn, I still bleed
But I'm not who I used to be

[Verse 3]
I fix a fence, I mend a chain
Patch the roof before the rain
But some nights I sit and stare
At the shape of you not there

[Pre-Chorus]
And I laugh too loud
At a half-full cup
Try to stand my ground
But I come undone

[Chorus]
I'm a broken man
(I'm a broken man)
Hold me if you can
(Hold me if you can)
I still burn, I still bleed
But I'm not who I used to be

[Bridge]
If I fall, don't turn away
I am learning how to stay
Piece by piece, line by line
Let me borrow one more night

(solo guitar )

[Final Chorus]
I'm a broken man
(I'm a broken man)
Hold me if you can
(Hold me if you can)
I still burn, I still bleed
But I'm reaching for the part of me''',
        ),
        Song(
          id: 's5_3',
          title: "Say it Please",
          duration: '3:44',
          genre: 'blues, electric blues, 12-bar blues',
          description: 'La rébellion contre l\'injustice et l\'oppression.',
          lyrics: '''[Verse 1]
You want a yes?
Then look at me
Don't just hover there
Say it clean
I got time
If you mean it
One small word
Could set it free

[Pre-Chorus]
Come a little closer
Don't make me guess
If you want my answer
Put it to the test

[Chorus]
Say it please
Say it please
Say my name
Then come to me
Say it please
Say it please
One soft word
And I might agree (I might agree)

[Verse 2]
You got that grin
And that patience now
Hands in your pockets
Acting all proud
But I know the game
When you want a chance
You gotta ask me right
You gotta take the stand

[Pre-Chorus]
Come a little closer
Don't make me guess
If you want my answer
Put it to the test

[Chorus]
Say it please
Say it please
Say my name
Then come to me
Say it please
Say it please
One soft word
And I might agree (I might agree)

[Bridge]
No more dragging it out
No more half-baked charm
Give me the simple truth
Straight from your heart
Yeah

[Final Chorus]
Say it please
Say it please
Say my name
Then come to me
Say it please
Say it please
One soft word
And I might agree (I might agree)
Say it please
Say it please
Now you know
What I need (what I need)''',
        ),
      ],
    ),
    Album(
      id: 'a6',
      title: 'I SING FOR YOU',
      year: '2023',
      genre: 'Jazz / Blues',
      description:
          'Les heures tardives d\'un club de jazz imaginaire, où l\'improvisation règne et les émotions parlent seules.',
      imagePath: 'asset/images/album8.jfif',
      gradientColors: ['#f7971e', '#ffd200'],
      songs: [
        Song(
          id: 's6_1',
          title: 'Sing for you',
          duration: '5:33',
          genre: 'modern R&B, ballad, soul',
          description: 'Le blues de la nuit profonde et ses contemplations.',
          lyrics: '''[Verse 1]
You walk in tired
Keys drop on the floor
You don’t say much
I’ve heard this hush before

Tea on the counter
Your head in your hands
You say
“It’s nothing”
But I still understand

[Chorus]
So I sing for you
When the words get stuck
I’ll pull them through
Every cracked and crooked truth
I’ll carry it in tune
I sing for you
When the room feels cold
I’ll lean in too
Where the hurting hides from view
I’ll stand right there
And sing for you

[Verse 2]
You hate your birthday
You hate the fuss
You count up your failures
Forget about us

So I light one candle
For each time you stayed
For every small morning
You showed up anyway

[Chorus]
So I sing for you
When the words get stuck
I’ll pull them through
Every cracked and crooked truth
I’ll carry it in tune
I sing for you
When the room feels cold
I’ll lean in too
Where the hurting hides from view
I’ll stand right there
And sing for you

[Bridge]
You don’t have to be brave tonight (oh no)
You don’t have to make it sound alright
Just breathe
I’ll fill the silence
With every note I know is true

[Chorus]
And I’ll sing for you
When the words get stuck
I’ll pull them through
Every cracked and crooked truth
I’ll carry it in tune
I sing for you
When your own voice feels worn and blue
Till you feel your light shine through
I’ll be right here
And sing for you''',
        ),
        Song(
          id: 's6_2',
          title: 'Open heart',
          duration: '3:55',
          genre: 'slow R&B, quiet storm',
          description: 'L\'élégance du jazz dans les rues de Paris.',
          lyrics: '''[Verse 1]
I kept the door chain on
Like a habit I wore
Hid the key in my palm
And smiled at the floor

You came in soft
Like rain on tin
Said, “leave the latch alone”
And let me breathe again

[Pre-Chorus]
Now the walls feel thin
When you call my name
I can hear my own blood
Start to change

[Chorus]
Open heart, open heart
Let you see me now
Open heart, open heart
I’m not folding down
Take the bruise, take the spark
Hold the parts that shook
Open heart, open heart
That’s how love looks
(open heart)

[Verse 2]
I used to count my lines
Before I spoke
Keep every want tucked tight
Like an old coat

But you kiss the truth
Out of my hands
Make a safe small room
Out of a wrecked-up plan

[Pre-Chorus]
Now the walls feel thin
When you call my name
I can hear my own blood
Start to change

[Chorus]
Open heart, open heart
Let you see me now
Open heart, open heart
I’m not folding down
Take the bruise, take the spark
Hold the parts that shook
Open heart, open heart
That’s how love looks
(open heart)

[Bridge]
If I tremble, stay
If I break, stay close
I don’t need perfect
I just need hope

So pull me near
Where the light can land
I’ll unclench my fear
In your shaking hand

[Final Chorus]
Open heart, open heart
Let you see me now
Open heart, open heart
I’m not hiding out
Take the bruise, take the spark
Hold the parts that shook
Open heart, open heart
That’s how love looks
(open heart)''',
        ),
        Song(
          id: 's6_1',
          title: 'At My Door',
          duration: '5:33',
          genre: 'modern R&B, contemporary',
          description: 'Le blues de la nuit profonde et ses contemplations.',
          lyrics: '''[Verse 1]
You showed up at my door
Hair wet from the storm
Shoes in your hand
Saying you "couldn’t stay home"

[Pre-Chorus]
Coffee on the stove going cold
You tracing hearts in the frost on the window
Saying "I don’t know what I’m looking for"
But you keep coming back here

[Chorus]
You’re at my door
Every time you swear you’re over me
In that old sweatshirt I forgot to keep
Half a smile, half an apology
You’re at my door
We both know how this is gonna end
You say "last time," then it starts again
Why do goodbyes always come back as 3AM friends
At my door

[Verse 2]
You laugh, then you look down
Ask "you still hate this town?"
I say I’ve tried to leave
You say "funny, I stick around"

[Pre-Chorus]
Your suitcase has dust in the seams
Guess you packed it more in your dreams
You say "I’m fine," but your hands still shake
As you reach for my keyring

[Chorus]
You’re at my door
Every time you swear you’re over me
In that old sweatshirt I forgot to keep
Half a smile, half an apology
You’re at my door
We both know how this is gonna end
You say "last time," then it starts again
Why do goodbyes always come back as 3AM friends
At my door

[Bridge]
Maybe this is all we are
Hallway hugs and borrowed scars
Too scared of the dark outside
Too scared to turn on every light

[Chorus]
You’re at my door
Every time you swear you’re over me
Breathing heavy like you couldn’t sleep
Carried by the weight of memory
You’re at my door
We both know how this is gonna end
You say "last time," then it starts again
And I stand frozen like I’ve never seen you before
At my door (at my door)''',
        ),
        Song(
          id: 's6_1',
          title: 'End Of The Day',
          duration: '5:33',
          genre: 'modern R&B soul',
          description: 'Le blues de la nuit profonde et ses contemplations.',
          lyrics: '''[Verse 1]
Keys hit the bowl by the front door
Shoes by the mat, jacket on the chair
Phone face down on the counter
Silence humming in the kitchen air

[Chorus]
At the end of the day
When the noise falls away
It’s just me and the things I didn’t say
At the end of the day
I’m a little worn out
But I’m still on my way
Trying to be someone I can face
At the end of the day

[Verse 2]
Dishes in the sink like small regrets
Mail piled up that I still forget
One light on in the hallway
Old song playing from a room somewhere (oh)

[Chorus]
At the end of the day
When the noise falls away
It’s just me and the things I didn’t say
At the end of the day
I’m a little worn out
But I’m still on my way
Trying to be someone I can face
At the end of the day

[Bridge]
Maybe I’ll get it right tomorrow
Maybe I already started, just too tired to know
I breathe in
Let the weight slip off my shoulders slow (so slow)
Solo guitar 
[Chorus]
At the end of the day
When the noise falls away
It’s just me and the things I’m brave enough to say
At the end of the day
I’m a little worn out
But I’m still on my way
Learning how to love this shifting face
At the end of the day''',
        ),
        Song(
          id: 's6_1',
          title: 'Trust In Me',
          duration: '5:33',
          genre: 'modern R&B soul, minimal pop',
          description: 'Le blues de la nuit profonde et ses contemplations.',
          lyrics: '''[Verse 1]
You’ve been counting all the cracks
On your bedroom ceiling
Heart racing like a train
Thoughts you don’t feel safe revealing
You say, “People always leave”
Then you look right past me
Like you’re bracing for the hit
Before the hurt can even be

[Chorus]
Trust in me
When your doubt gets loud and heavy
Lean on me
When your hands shake, when you’re unsteady
I’m not here to watch you break
I’m here to help you breathe
If the whole world walks away
You can trust in me (trust in me)

[Verse 2]
You keep laughing off the ache
Call it “just a bad day”
Change the subject, change your face
Till the tears all go away
But I’ve seen the midnight mess
Mascara on the pillowcase
You can hide it from the mirror
You don’t have to hide it from my face

[Chorus]
Trust in me
When your doubt gets loud and heavy
Lean on me
When your hands shake, when you’re unsteady
I’m not here to watch you break
I’m here to help you breathe
If the whole world walks away
You can trust in me (oh, trust in me)
Solo guitar 
[Bridge]
I won’t rush your healing
I won’t rush your words
We can sit in all this silence
Till your heartbeat’s finally heard
Every scar you’re guarding
Every fear you keep
Lay it in my open palms
I’ll hold it while you sleep

[Chorus]
Trust in me
When your doubt gets loud and heavy
Lean on me
When your hands shake, when you’re unsteady
I’m not here to watch you break
I’m here to help you breathe
If the whole world walks away
You can trust in me
Yeah, if the whole world walks away
You can trust in me (trust in me)''',
        ),
        Song(
          id: 's6_1',
          title: 'Maybe',
          duration: '5:33',
          genre: 'modern R&B, ballad, soul',
          description: 'Le blues de la nuit profonde et ses contemplations.',
          lyrics: '''[Verse 1]
You call
I stare at the ceiling
Phone face down on the bed
Every word that I’m rehearsing
Turns to dust in my head

[Chorus]
Maybe I love you
Maybe I’m scared to
Maybe I’m stuck on
All that I stand to lose
Maybe I need you
More than I ever say
So I hide behind a "maybe"
And watch you walk away

[Verse 2]
You laugh
My chest does that cracking
Like the first frost on glass
I say
“Yeah
We should hang sometime”
Then I choke on the past

[Chorus]
Maybe I love you
Maybe I’m scared to
Maybe I’m stuck on
All that I stand to lose
Maybe I need you
More than I ever say
So I hide behind a "maybe"
And watch you walk away

[Bridge]
How many chances
Can one word steal?
How many nights
Till I learn to be real?
If I say “stay”
Would you even stay?

[Chorus]
Maybe I love you
Maybe you know too
Maybe you waited
Till the maybes felt like truth
Maybe tomorrow
I finally say your name
Drop the weight of every "maybe"
And ask you anyway''',
        ),
        Song(
          id: 's6_1',
          title: 'Pull Me In',
          duration: '5:33',
          genre: 'modern R&B, soul, minimal ',
          description: 'Le blues de la nuit profonde et ses contemplations.',
          lyrics: '''[Hook / Chorus]

Pull me in… don’t let go
Say my name… nice and slow
In your arms… I lose control
You got me… body and soul

[Verse 1]

Late night, we don’t speak
But your eyes say everything
One touch, I can feel
Something I know is real

[Hook / Chorus]

Pull me in… don’t let go
Say my name… nice and slow
In your arms… I lose control
You got me… body and soul

[Verse 2]

Heartbeat next to mine
Moving slow, lost in time
No space in between
You’re everything I need

Hook / Chorus]

Pull me in… don’t let go
Say my name… nice and slow
In your arms… I lose control
You got me… body and soul

[Hook / Chorus]

Pull me in… don’t let go
Say my name… nice and slow
In your arms… I lose control
You got me… body and soul

[Hook / Outro (Loopable)]



Pull me in… (pull me in…)
Don’t let go…''',
        ),
        Song(
          id: 's6_1',
          title: 'In Winter',
          duration: '5:33',
          genre: 'folk R&B fusion, soul, gospel',
          description: 'Le blues de la nuit profonde et ses contemplations.',
          lyrics: '''[Verse 1]
Your breath hangs faint
above your scarf
Red nose, chapped hands
and a tired laugh
Boots leave crooked
lines in the frost
We count our steps
forget the cost

[Chorus]
In winter
we walk the quiet streets
talking into clouds of heat
like kids again, like kids again
In winter
every word feels warm
held inside our shaking palms
till they sink in, till they sink in

[Verse 2]
Window glow
on your wool cap brim
You trace hearts
on a fogged-up rim
Tea bag tags
on the kitchen floor
Snow piled high
against the door
Solo guitar 
[Chorus]
In winter
we walk the quiet streets
talking into clouds of heat
like kids again, like kids again
In winter
every word feels warm
held inside our shaking palms
till they sink in, till they sink in''',
        ),
        Song(
          id: 's6_1',
          title: 'Be My Guide',
          duration: '5:33',
          genre: 'modern R&B soul, acoustic',
          description: 'Le blues de la nuit profonde et ses contemplations.',
          lyrics: '''[Verse 1]
I get lost on quiet mornings
Coffee cold
My thoughts run wild
Maps and plans all blur together
I feel small
I feel like a child

[Chorus]
Be my guide
Through the days I don't understand
Be the hand
That reaches back for mine
If I stall
If I slip
If I fall behind
Turn around
Walk me back into the light
Be my guide

[Verse 2]
Say the truth
But say it softly
Show me where the turning is
I don't need a perfect answer
Just your eyes saying
"we got this" (yeah)

[Chorus]
Be my guide
Through the days I don't understand
Be the hand
That reaches back for mine
If I stall
If I slip
If I fall behind
Turn around
Walk me back into the light
Be my guide

[Bridge]
You don't have to know the ending
Just stay with me while we decide
Every step is less confusing
When you're walking at my side (oh)

[Chorus]
Be my guide
Through the days I don't understand
Be the hand
That reaches back for mine
If I stall
If I slip
If I fall behind
Turn around
Walk me back into the light
Be my guide''',
        ),
        Song(
          id: 's6_1',
          title: 'Tomorrow',
          duration: '5:33',
          genre: 'modern R&B, soul, intimate vocal pop',
          description: 'Le blues de la nuit profonde et ses contemplations.',
          lyrics: '''[Verse 1]
I left the dishes in the sink
Your sweater on the backroom chair
You said you'd call me in a week
It's been three months, you're everywhere

[Pre-Chorus]
But I still write your name
In the margin of my plans
Circle it, then cross it out
Like I ever had a chance

[Chorus]
Maybe tomorrow I'll forget your birthday
Maybe tomorrow I won't check my phone
Maybe tomorrow I'll stop replaying
Everything I said, every way I was wrong
Tomorrow, tomorrow
Keeps dragging me along

[Verse 2]
Your coffee mug is on the shelf
Lipstick print and chipped white glaze
I tell my friends I'm doing well
They nod and let me have that phase

[Pre-Chorus]
I keep changing all the routes
So I don't pass your old front door
Still I end up on that street
Like my feet remember more

[Chorus]
Maybe tomorrow I'll forget your birthday
Maybe tomorrow I won't check my phone
Maybe tomorrow I'll stop replaying
Everything I said, every way I was wrong
Tomorrow, tomorrow
Keeps dragging me along

[Bridge]
I mark the days with tiny stars
Every time I think of you less
Calendar full of almost-healed
Paper proof of this slow progress
Solo guitar 
[Chorus]
Maybe tomorrow I'll sleep through the sunrise
Maybe tomorrow I'll feel like I'm home
Maybe tomorrow I'll stop comparing
Every little thing to when I wasn't alone
Tomorrow, tomorrow
One step, then it's gone
Tomorrow, tomorrow
I'm learning to move on''',
        ),
      ],
    ),
    Album(
      id: 'a7',
      title: 'To be with you',
      year: '2024',
      genre: 'Ambient / Space',
      description:
          'Un voyage cosmique à travers les galaxies, des sons atmosphériques qui évoquent l\'immensité de l\'univers.',
      imagePath: 'asset/images/album3.jfif',
      gradientColors: ['#5ffc89', '#302b63'],
      songs: [
        Song(
          id: 's7_1',
          title: 'To be with you',
          duration: '6:12',
          genre: 'acoustic pop ballad',
          description:
              'Une errance cosmique dans les profondeurs de l\'espace.',
          lyrics: '''[Verse 1]
You said “come over”
Coffee on the stove
Bare feet on the counter
Laughing in your clothes

[Chorus]
All I want is to be with you
Nothing fancy
Nothing new
Sunday mornings
Midnight drives
Every wrong that turns out right
If I get one thing
If I get one truth
Let it be this
To be with you

[Verse 2]
Your head on my shoulder
Talking ‘bout our fears
You trace little circles
I count every year

[Chorus]
All I want is to be with you
Nothing fancy
Nothing new
Sunday mornings
Midnight drives
Every wrong that turns out right
If I get one thing
If I get one truth
Let it be this
To be with you

[Bridge]
If the plans all change
If the sky falls through
I’ll take less of the world
For one more day with you (yeah)

[Chorus]
All I want is to be with you
Nothing fancy
Only you
Kitchen dancing
Quiet nights
Silly fights that end in smiles
If I get one thing
If I get one truth
Let it be this
To be with you''',
        ),
        Song(
          id: 's7_2',
          title: 'Over You',
          duration: '4:47',
          genre: 'pop ballad, acoustic pop',
          description: 'La magie des lumières du nord en sons.',
          lyrics: '''[Verse 1]
I poured your coffee in my favorite cup
Just to watch it getting cold
Still catch your name in every crowded room
Then pretend I'm made of stone

[Pre-Chorus]
You left your sweater on the back of the chair
Like you might come back someday
I'm talking tough but I'm stuck in the doorway
Still tasting your name

[Chorus]
I'm not over you
I just learned to say I'm fine
Got your ghost in every mirror
Standing right behind my eyes
I'm not over you
I just function like I am
Yeah
I'm laughing
Yeah
I'm working
Still I reach out for your hand
I keep saying that I'm through
But I'm not over you

[Verse 2]
Your toothbrush waits like it's on reserve
Drawers still half-occupied
I scroll past photos that I swore I'd burn
Hit "back" instead of "goodbye"

[Pre-Chorus]
All of my friends keep taking your side
When they tell me I'll move on
They don't see how every street I drive down
Echoes with your song

[Chorus]
I'm not over you
I just learned to say I'm fine
Got your ghost in every mirror
Standing right behind my eyes
I'm not over you
I just function like I am
Yeah
I'm laughing
Yeah
I'm working
Still I reach out for your hand
I keep saying that I'm through
But I'm not over you

[Bridge]
One day these walls
Won't know your name
One day my heart
Won't flinch when it rains
But tonight I'm tracing
Every line of your face in the dark
Still talking to the air
Like you're here in my arms (oh)
(Solo guitar)
[Chorus]
I'm not over you
I just learned to say I'm fine
Got your ghost in every mirror
Standing right behind my eyes
I'm not over you
I just function like I am
Yeah
I'm laughing
Yeah
I'm working
Still I reach out for your hand
I keep saying that I'm through
But I'm not over you''',
        ),
        Song(
          id: 's7_3',
          title: 'Change Your Mind',
          duration: '7:03',
          genre: 'acoustic pop, contemporary',
          description: 'Le silence absolu entre les étoiles.',
          lyrics: '''[Verse 1]
You keep your suitcase by the doorway
Shoes already facing out
Coffee getting cold between us
You trace circles in your doubt

[Pre-Chorus]
Name all the reasons
You think this is right
But your hands shake
When you say goodbye

[Chorus]
If you change your mind
I’ll leave the porch light on
I’ll leave my pride outside
I’ll keep your favorite song
If you turn around
On that halfway drive
I’ll be waiting at the window
If you change your mind

[Verse 2]
We learned each creak inside this hallway
Every stubborn
Sticking drawer
You say “people grow in pieces”
But whose pieces are these for?

[Pre-Chorus]
You fold up a T-shirt
And pause like you might
Put it back
Pretend we’re fine

[Chorus]
If you change your mind
I’ll leave the porch light on
I’ll leave my pride outside
I’ll keep your favorite song
If you turn around
On that halfway drive
I’ll be waiting at the window
If you change your mind

[Bridge]
You don’t have to promise
You don’t have to stay
Just don’t turn this moment
Into something we can’t say
Call me from the driveway
Call me in July
Call me when you’re tired of
Telling yourself lies (oh)
(Solo guitar)
[Chorus]
If you change your mind
I’ll leave the porch light on
I’ll leave my pride outside
I’ll keep your favorite song
If you turn around
On that halfway drive
I’ll be waiting at the window
If you change your mind
Chorus]
If you change your mind
I’ll leave the porch light on
I’ll leave my pride outside
I’ll keep your favorite song
If you turn around
On that halfway drive
I’ll be waiting at the window
If you change your mind''',
        ),
        Song(
          id: 's7_3',
          title: 'Walking Away',
          duration: '7:03',
          genre: 'acoustic pop ballad',
          description: 'Le silence absolu entre les étoiles.',
          lyrics: '''[Verse]
Streetlights blur to streaks of gold
Another story untold
My shadow stretches long and thin
Where does a new life begin

[Prechorus]
My heart a drum
Beats for someone

[Chorus]
Walking away
Walking away
No more yesterday
Walking away

[Verse 2]
Footsteps echo down the lane
Washing out the falling rain
Old feelings start to fade to gray
I'm just walking away

[Chorus]
Walking away
Walking away
No more yesterday
Walking away

guitar solo 

[Bridge]
Maybe I'm crazy maybe I'm wise
Just a fool for new skies
A fresh start a brand new dawn
Gotta keep moving on and on

Chorus]
Walking away
Walking away
No more yesterday
Walking away

Chorus]
Walking away
Walking away
No more yesterday
Walking away

guitar solo fading''',
        ),
        Song(
          id: 's7_3',
          title: "it's Not Like Before",
          duration: '7:03',
          genre: 'pop ballad, acoustic soul',
          description: 'Le silence absolu entre les étoiles.',
          lyrics: '''[Verse 1]
We used to talk all night, no sleep
Now it’s silence in between
Same room but miles apart
You don’t reach for me like the start

[Pre-Chorus]
Something changed, I feel it in your touch
We still here, but it’s not us

[Chorus]
It’s not like before, no more
We don’t love like we did, I’m sure
Used to feel like heaven’s door
Now it’s cold, it’s not like before
It’s not like before, no more
Hearts don’t beat like they did before
Tell me what we’re fighting for
When it’s not like before
Verse 2]
We say “we’re fine” but it’s a lie
I see the distance in your eyes
Every word feels rehearsed
Like we’re scared to make it worse

[Pre-Chorus]
I remember how it used to be
Now it’s just a memory

Chorus]
It’s not like before, no more
We don’t love like we did, I’m sure
Used to feel like heaven’s door
Now it’s cold, it’s not like before
It’s not like before, no more
Hearts don’t beat like they did before
Tell me what we’re fighting for
When it’s not like before
(Guitar solo)

Bridge]
Maybe we tried too hard to stay
When love was already slipping away
Holding on just breaks us more
’Cause it’s not like before
Chorus]
It’s not like before, no more
We don’t love like we did, I’m sure
Used to feel like heaven’s door
Now it’s cold, it’s not like before
It’s not like before, no more
Hearts don’t beat like they did before
Tell me what we’re fighting for
When it’s not like before


[Outro / Hook]
It’s not like before…
And I can’t pretend no more
''',
        ),
        Song(
          id: 's7_3',
          title: 'Empty Cup',
          duration: '7:03',
          genre: 'pop ballad, acoustic pop',
          description: 'Le silence absolu entre les étoiles.',
          lyrics: '''[Verse 1]
You say it's just a season
I say it's every night
You kiss me like a habit
Eyes already gone from mine

[Chorus]

You don't fill me up
You just keep me from the bottom
Holding out this empty cup
Praying you remember to pour on it
I keep calling this love
But my heart knows what it's not
You don't fill me up
You just keep me from the drop

[Verse 2]
We talk about the weather
Skip the reasons why
We share the same old sofa
But not the same tired mind

[Chorus]

You don't fill me up
You just keep me from the bottom
Holding out this empty cup
Praying you remember to pour on it
I keep calling this love
But my heart knows what it's not
You don't fill me up
You just keep me from the drop

[Bridge]

Maybe I'm scared to be thirsty
Scared of the ache
Of the dry
But staying half-hearted is hurting me worse
Than saying goodbye
(Solo guitar)

[Chorus]

You don't fill me up
You just keep me from the bottom
Holding out this empty cup
Praying you remember to pour on it
I keep calling this love
But my heart knows what it's not
You don't fill me up
So I’m letting this cup drop
You don't fill me up
You just keep me from the bottom
Holding out this empty cup
Praying you remember to pour on it
I keep calling this love
But my heart knows what it's not
You don't fill me up
So I’m letting this cup drop''',
        ),
        Song(
          id: 's7_3',
          title: 'Never Enough',
          duration: '7:03',
          genre: 'acoustic pop, pop ballad',
          description: 'Le silence absolu entre les étoiles.',
          lyrics: '''[Verse 1]
You said you liked my old blue sweater
So I wore it every time
Still you stared right past my shoulder
Scrolling through your other life

[Chorus]
It's never enough
Is it?
All of my love
You miss it
I give and I give till I'm empty and rough
And somehow it's never
Never enough
It's never enough
Is it?
You drink me down
Then pivot
I keep pouring out
But you don't fill me up
And somehow it's never
Never enough

[Verse 2]
Taught myself your little habits
Birthdays
Fears
Your coffee kind
You forgot my last promotion
Said it slipped your busy mind

[Chorus]
It's never enough
Is it?
All of my love
You miss it
I give and I give till I'm empty and rough
And somehow it's never
Never enough
It's never enough
Is it?
You drink me down
Then pivot
I keep pouring out
But you don't fill me up
And somehow it's never
Never enough

[Bridge]
Maybe I'm done being endless
Maybe I'm done being kind
If I walk out of this doorway
Will I finally cross your mind?

[Chorus]
It's never enough
Is it?
All of my love
You miss it
I give and I give till I'm empty and rough
And somehow it's never
Never enough
It's never enough
Is it?
You reach for me
Too late this
I finally choose me
And that has to be enough
For once I'm saying
I am enough
It's never enough
Is it?
All of my love
You miss it
I give and I give till I'm empty and rough
And somehow it's never
Never enough
It's never enough
Is it?
You reach for me
Too late this
I finally choose me
And that has to be enough
For once I'm saying
I am enough''',
        ),
        Song(
          id: 's7_3',
          title: "What It's Not",
          duration: '7:03',
          genre: 'acoustic pop, pop ballad',
          description: 'Le silence absolu entre les étoiles.',
          lyrics: '''[Verse 1]
You say you’re “fine
” eyes on the floor
Coffee gone cold by the bedroom door
Laughing at nothing
Scrolling too hard
Dodging the questions that land like sparks

[Chorus]
It’s not just “tired
” when you fade out mid-sentence
It’s not “I’m busy
” when you vanish for days
It’s not “just stress
” when you flinch at my presence
Whatever this is
Whatever this is
It’s not what you say

[Verse 2]
You call me “love
” then you call me “friend”
Change up the story
Start to pretend
You hug me tight
But your hands feel wrong
Like you’re already halfway gone

[Chorus]
It’s not just “tired
” when you fade out mid-sentence
It’s not “I’m busy
” when you vanish for days
It’s not “just stress
” when you flinch at my presence
Whatever this is
Whatever this is
It’s not what you say
(Solo guitare)
[Bridge]
It’s not a phase
Not a rough patch
Not something small
We’ll just “get past”
It’s the truth you bury
Under every “I’m okay”
And I’m done guessing
What it’s not
When you won’t say

[Chorus]
It’s not just “tired
” when you fade out mid-sentence
It’s not “I’m busy
” when you push me away
It’s not “just stress
” when you fear your own reflection
Whatever this is
Whatever this is
It’s not what you say

It’s not just “tired
” when you fade out mid-sentence
It’s not “I’m busy
” when you push me away
It’s not “just stress
” when you fear your own reflection
Whatever this is
Whatever this is
It’s not what you say
( Solo guitar fade)''',
        ),
        Song(
          id: 's7_3',
          title: "Don't Pretend",
          duration: '7:03',
          genre: 'acoustic pop, indie pop',
          description: 'Le silence absolu entre les étoiles.',
          lyrics: '''[Verse 1]
You say you're fine
Eyes say you're tired
Mouth makes a joke
Hands start a fire in your sleeves

You change the subject
Right when it hurts
Laugh in the middle
Of the worst kind of words

[Chorus]
Don't pretend
That it never cut you open
Don't pretend
You don't wake up in the cold again
If your voice starts to shake
Let it bend
Let it break
I can meet you in the middle of the mess
My friend
Just don't pretend

[Verse 2]
You stack up stories
Like boxes in halls
Names on the labels
Dust on them all

I see you scrolling
Blue light on your face
Saving old pictures
You swore you'd erase

[Chorus]

Don't pretend
That it never cut you open
Don't pretend
You don't wake up in the cold again
If your voice starts to shake
Let it bend
Let it break
I can meet you in the middle of the mess
My friend
Just don't pretend (yeah)
(Solo guitare)
[Bridge]
You don't have to be brave for me
You don't have to stage every scene
Let the mascara run
Let the armor rust
If you fall apart right here
It's safe to trust

[Chorus]

Don't pretend
That it never cut you open
Don't pretend
You don't wake up in the cold again
If your voice starts to shake
Let it bend
Let it break
I can meet you in the middle of the mess
My friend
Just don't pretend
Just don't pretend (oh)''',
        ),
        Song(
          id: 's7_3',
          title: "What it's Not",
          duration: '7:03',
          genre: 'acoustic pop, pop ballad',
          description: 'Le silence absolu entre les étoiles.',
          lyrics: '''[Verse 1]
You say you’re “fine
” eyes on the floor
Coffee gone cold by the bedroom door
Laughing at nothing
Scrolling too hard
Dodging the questions that land like sparks

[Chorus]
It’s not just “tired
” when you fade out mid-sentence
It’s not “I’m busy
” when you vanish for days
It’s not “just stress
” when you flinch at my presence
Whatever this is
Whatever this is
It’s not what you say

[Verse 2]
You call me “love
” then you call me “friend”
Change up the story
Start to pretend
You hug me tight
But your hands feel wrong
Like you’re already halfway gone

[Chorus]
It’s not just “tired
” when you fade out mid-sentence
It’s not “I’m busy
” when you vanish for days
It’s not “just stress
” when you flinch at my presence
Whatever this is
Whatever this is
It’s not what you say
(Solo guitare)
[Bridge]
It’s not a phase
Not a rough patch
Not something small
We’ll just “get past”
It’s the truth you bury
Under every “I’m okay”
And I’m done guessing
What it’s not
When you won’t say

[Chorus]
It’s not just “tired
” when you fade out mid-sentence
It’s not “I’m busy
” when you push me away
It’s not “just stress
” when you fear your own reflection
Whatever this is
Whatever this is
It’s not what you say

It’s not just “tired
” when you fade out mid-sentence
It’s not “I’m busy
” when you push me away
It’s not “just stress
” when you fear your own reflection
Whatever this is
Whatever this is
It’s not what you say
( Solo guitar fade)''',
        ),
      ],
    ),
    Album(
      id: 'a8',
      title: 'Crazy love',
      year: '2023',
      genre: 'Pop / Chanson',
      description:
          'Des chansons d\'amour passionnées, des mélodies mémorables pour tous ceux qui ont aimé intensément.',
      imagePath: 'asset/images/album7.jfif',
      gradientColors: ['#ff416c', '#ff4b2b'],
      songs: [
        Song(
          id: 's8_1',
          title: 'Inside your love',
          duration: '3:38',
          genre: 'Pop',
          description: 'contemporary R&B, soul.',
          lyrics: '''[Verse 1]
Soft touch, slow night
Feel your heartbeat next to mine
No rush, just time
Everything just feels right

Your eyes, your skin
Got me lost deep within
No words, just us
I don’t wanna miss this

[Pre-Chorus]
Every moment, every move
Pulls me deeper into you

[Chorus]
I’m falling inside your love
Like I never did before
Every breath, every touch
Got me wanting more

I get lost in your light
Like the stars above
I don’t need nothing else
When I’m inside your love

[Verse 2]
Warm hands, your smile
Got me drifting for a while
No fear, no pain
You wash it all away

Your voice, so low
Say my name, don’t let go
Right here, right now
This is all I know

[Chorus]
I’m falling inside your love
Like I never did before
Every breath, every touch
Got me wanting more

I get lost in your light
Like the stars above
I don’t need nothing else
When I’m inside your love

guitar solo + adlibs

[Bridge – soft, sensual, space for vocal runs]
(Ooh…) hold me closer, don’t let go
(Ooh…) let me feel what I don’t know
All I need is right here in your arms

[Final Chorus – layered harmonies]
I’m falling inside your love
Deeper than I’ve ever gone
Every beat, every touch
Feels like home

[Outro – guitar solo + adlibs]
Inside your love…
(yeah… yeah…)
Don’t let me go…''',
        ),
        Song(
          id: 's8_2',
          title: 'Stay Tonight',
          duration: '4:01',
          genre: 'ballad, intimate acoustic',
          description: 'Une promesse d\'amour éternel.',
          lyrics: '''
[intro sax]
[Verse 1 (Male)]
I been holding back these words too long
Every night feels the same without you
Shadows dancing where your touch belonged
Tell me, baby, what am I to do

[Verse 2 (Female)]
I can hear it in the way you breathe
Like a secret you can’t hide
I’ve been scared of what we could be
But I’m done running tonight

[Pre-Chorus (Both)]
We’re standing on the edge of something real
Don’t let go now, don’t you let it fade

[Chorus (Both)]
Stay tonight, don’t turn away
Let the silence say what we can’t say
Hearts collide in the dark so slow
If we fall, let it be, let it show
Stay tonight… just stay

[Verse 3 (Male)]
Every scar tells a story true
But I’d trade them just to feel you close
In your eyes I see something new
Like a fire I don’t wanna lose

[Verse 4 (Female)]
If I reach, will you take my hand
No more walls, no more disguise
Maybe love wasn’t in the plan
But it’s right here in your eyes

[Pre-Chorus (Both)]
We’re closer than we’ve ever been before
Don’t be afraid, don’t fight it anymore

[Chorus (Both)]
Stay tonight, don’t turn away
Let the silence say what we can’t say
Hearts collide in the dark so slow
If we fall, let it be, let it show
Stay tonight… just stay

[solo sax]
[Bridge (Female → Male → Both)]
(F) What if this is where we begin
(M) What if I let you in
(Both) No more hiding, no more pain
Just your love calling my name

[Final Chorus (Big / Choir feel)]
Stay tonight, don’t fade away
Let our broken pieces find their place
Through the tears, through the unknown
We don’t have to be alone
Stay tonight… just stay
Stay tonight… just stay**''',
        ),
        Song(
          id: 's8_3',
          title: 'To Make it throught',
          duration: '3:15',
          genre: 'R&B, soul, contemporary',
          description: 'Une invitation à danser sous les étoiles.',
          lyrics: '''[Verse 1]
Late night, no lights
Just me and these thoughts again
Heart tired, don’t fight
But I won’t let it win

Slow steps, deep breath
I hear your voice in my head
Sayin’ “hold on, don’t break”
Even when hope feels dead

[Pre-Chorus]
I been fallin’, I been low
But I’m stronger than I know

[Chorus]
I just need a little light
To make it through
Just a spark in the night
To pull me through

When the world feels cold
And I’m losing you
I hold on to what’s true
Just to make it through

[Verse 2]
Cold rain, my skin
But I’m learning how to stand
No shame, no fear
I’m rebuilding who I am

Each scar, each tear
Got a story I can’t hide
But I’m still right here
With a fire inside

[Pre-Chorus]
I been broken, I been down
Still I’m rising from the ground
guitar solo
[Chorus]
I just need a little light
To make it through
Just a spark in the night
To pull me through

When the world feels cold
And I’m losing you
I hold on to what’s true
Just to make it through

[Bridge – (soft, emotional, space for vocal runs)]
(Ooh…) don’t let me fade away
(Ooh…) I’m stronger every day
Even in the dark, I’ll find my way

[Final Chorus – layered harmonies]
I just need a little light
To make it through
Every tear I cried
Leads me back to you

Even when I fall
I’ll break right through
I’ll become someone new
Just to make it through

[Outro – guitar solo + vocal adlibs]
(Ohh… yeah…)
Make it through…
(I’ll make it through…)''',
        ),
        Song(
          id: 's8_3',
          title: 'Tell me',
          duration: '3:15',
          genre: 'acoustic pop, pop ballad',
          description: 'Une invitation à danser sous les étoiles.',
          lyrics: '''[Verse 1]
Late night, no sleep
Got your voice inside of me
Your touch, your eyes
Still running through my mind

Cold room, slow time
Thinking ‘bout you every night
Don’t know what’s real
But I know what I feel

[Pre-Chorus]
If it’s love, don’t hide it now
I need truth, don’t let me down

Chorus]
Tell me, do you feel it too
Tell me, am I close to you
Every time I call your name
It don’t ever feel the same

Tell me, should I let you go
Or hold on and never know
I don’t wanna lose your love
Tell me what you’re thinking of

[Verse 2] femelle 
Your smile, your skin
Got me falling once again
No lies, just truth
I don’t wanna lose you

Duet ( male and femelle)
One touch, one look
Got me caught like I’m hooked
No games, no pride
Just keep me by your side
Solo guitar 

Both ( male and femelle)
[Chorus] 
Tell me, do you feel it too
Tell me, am I close to you
Every time I call your name
It don’t ever feel the same

Tell me, should I let you go
Or hold on and never know
I don’t wanna lose your love
Tell me what you’re thinking of

Solo sax 
Bridge – soft, space for runs]
(Ooh…) don’t leave me in the dark
(Ooh…) I’m reaching for your heart
Say it now, don’t let it fall apart

Both ( male and femele)
[Final Chorus – harmonies]
Tell me… do you feel it too
Tell me… I’m still here for you

[Outro – guitar + adlibs]
Tell me…
(yeah… yeah…)
Don’t let go…''',
        ),
        Song(
          id: 's8_3',
          title: 'I remember',
          duration: '3:15',
          genre: 'modern R&B, soul ballad',
          description: 'Une invitation à danser sous les étoiles.',
          lyrics: '''[Verse]
I remember like it's yesterday
Like an awkward stranger just walked in
Like your perfume when I walked in
The smell lingers in my memory
And it won't go away

[Pre-Chorus]
How can you just disappear
I still feel your fingers through my hair

[Chorus]
And now I know why I had to let you go
But I can't help it; I remember
And now I know why I had to let you go
But I can't help it; I remember

[Verse 2]
I remember how you kissed my neck
Like you never had before
And you whispered "more"
Now your voice
It lives inside my head
And I can't make it stop

[Pre-Chorus]
How can you just disappear
I still feel your fingers through my hair

[Chorus]
And now I know why I had to let you go
But I can't help it; I remember
And now I know why I had to let you go
But I can't help it; I remember
And now I know why I had to let you go
But I can't help it; I remember
And now I know why I had to let you go
But I can't help it; I remember''',
        ),
        Song(
          id: 's8_3',
          title: 'Maybe',
          duration: '3:15',
          genre: 'modern R&B, ballad, soul',
          description: 'Une invitation à danser sous les étoiles.',
          lyrics: '''[Verse 1]
You call
I stare at the ceiling
Phone face down on the bed
Every word that I’m rehearsing
Turns to dust in my head

[Chorus]
Maybe I love you
Maybe I’m scared to
Maybe I’m stuck on
All that I stand to lose
Maybe I need you
More than I ever say
So I hide behind a "maybe"
And watch you walk away

[Verse 2]
You laugh
My chest does that cracking
Like the first frost on glass
I say
“Yeah
We should hang sometime”
Then I choke on the past

[Chorus]
Maybe I love you
Maybe I’m scared to
Maybe I’m stuck on
All that I stand to lose
Maybe I need you
More than I ever say
So I hide behind a "maybe"
And watch you walk away

[Bridge]
How many chances
Can one word steal?
How many nights
Till I learn to be real?
If I say “stay”
Would you even stay?

[Chorus]
Maybe I love you
Maybe you know too
Maybe you waited
Till the maybes felt like truth
Maybe tomorrow
I finally say your name
Drop the weight of every "maybe"
And ask you anyway''',
        ),
        Song(
          id: 's8_3',
          title: "That's You",
          duration: '3:15',
          genre: 'modern soul, ballad, cinematic',
          description: 'Une invitation à danser sous les étoiles.',
          lyrics: '''[Verse 1]
Some girls give you just enough
A little taste of the sun
Enough to keep you hangin' on
Some girls leave you with no doubt
They tell you just what they want
It's on you if you fuck it up

[Pre-Chorus]
I thought I wanted something easy
Then you came and changed it completely

[Chorus]
That's you
My body's tellin' me it's true
And it's never been so sure of anything before
And I don't wanna wait no more
You got me all out of control
And I wanna do everything you want me to
And I know it's you

[Verse 2]
Some girls don't know how to play
They give it all away
They never know how to make you stay
Some girls make you feel so alone
You only get them at home
But when you're out
You feel unknown


[Pre-Chorus]
I thought I wanted something easy
Then you came and changed it completely
solo guitar
.
[Chorus]
That's you
My body's tellin' me it's true
And it's never been so sure of anything before
And I don't wanna wait no more
You got me all out of control
And I wanna do everything you want me to
And I know it's you
[Bridge]
It's you
It's you
And I know it's you
I know it's you
It's you''',
        ),
        Song(
          id: 's8_3',
          title: 'Wishper',
          duration: '3:15',
          genre: 'modern R&B, soul ballad',
          description: 'Une invitation à danser sous les étoiles.',
          lyrics: '''[Verse]
What did you say
When I walked away
Did you whisper my name
Did you wish I stayed
Did you curse the day
That I left you with my ghost
And I don't know
What you said
But I can't let go

[Pre-Chorus]
Was it I love you
Was it I hate you

[Chorus]
Was it I want you
Back
Was it I'll be here
If you want me near
Was it if you want me
Baby
Come back

[Verse 2]
So say it again
But don't let me go
Say it again
So that I know
That you'll still be there
When I come home
So say it again
Before I go
solo guitar 

[Chorus]
Was it I want you
Back
Was it I'll be here
If you want me near
Was it if you want me
Baby
Come back

[Outro]
Whisper
My name
Whisper
My name''',
        ),
        Song(
          id: 's8_3',
          title: 'Missing You',
          duration: '3:15',
          genre: 'R&B, soul, ballad',
          description: 'Une invitation à danser sous les étoiles.',
          lyrics: '''[Verse]
Some days I don't think of you at all
And others I'm still tryna break the fall
I got so good at feeling small
In the absence of your touch

[Chorus]
Sometimes I feel like a child
In my heart I'm terrified
Wanna run back to you
Yeah
It's childish but it's true
It's like I never had a clue
How to make it through
Missing you

[Verse 2]
In my head
It's been a thousand years
Still I wait for you to reappear
Though I know you were never here
In the way I thought you were

[Chorus]
Sometimes I feel like a child
In my heart I'm terrified
Wanna run back to you
Yeah
It's childish but it's true
It's like I never had a clue
How to make it through
Missing you

solo guitar 

Chorus]
Sometimes I feel like a child
In my heart I'm terrified
Wanna run back to you
Yeah
It's childish but it's true
It's like I never had a clue
How to make it through
Missing you''',
        ),
        Song(
          id: 's8_3',
          title: 'In My Mind',
          duration: '3:15',
          genre: 'modern R&B, soul ballad',
          description: 'Une invitation à danser sous les étoiles.',
          lyrics: '''[Verse]
The sun is shining down on me
It burns my skin but I can't see
If you're around
Are you around?

[Prechorus]
I know it's getting late
I really wanna stay
But baby
In my mind
In my mind
I don't think that it's right

[Chorus]
And you say that you love me
But you don't know what it means
And I know that you're sorry
But you're too in love with me
In my mind
In my mind
It's alright

[Verse 2]
My eyes are looking back at me
They're hazel brown but all I see
Are shades of you
Is that you?

[Prechorus]
I know it's getting late
I really wanna stay
But baby
In my mind
In my mind
I don't think that it's right
solo guitar
[Chorus]
And you say that you love me
But you don't know what it means
And I know that you're sorry
But you're too in love with me
In my mind
In my mind
It's alright
[Chorus]
And you say that you love me
But you don't know what it means
And I know that you're sorry
But you're too in love with me
In my mind
In my mind
It's alright''',
        ),
        Song(
          id: 's8_3',
          title: 'Crazy love',
          duration: '3:15',
          genre: 'acoustic ballad',
          description: 'Une invitation à danser sous les étoiles.',
          lyrics: '''[Verse 1]
You show up late
Coffee on your sleeve
Wrong train
Laugh when you miss my street
Say you meant to anyway
You steal my fries
Talk through all the previews too
Every little wreck you are
Makes me run to you

[Chorus]
It’s that crazy love
Wild and undone
Kissing in the grocery line
Dropping what we just spun
We fight
Slam doors
Then pull each other close
Who else would I be stupid for?
Yeah
This crazy love
Is the only thing I’m sure of

[Verse 2]
You lose your keys
Find them in the fridge somehow
Dance in the laundromat
Spinning with the colors now
My friends all say
“You two make no sense at all”
But they don’t see the way
You catch me when I fall

[Chorus]
It’s that crazy love
Wild and undone
Kissing in the grocery line
Dropping what we just spun
We fight
Slam doors
Then pull each other close
Who else would I be stupid for?
Yeah
This crazy love
Is the only thing I’m sure of

[Bridge]
We’re a mess
We’re a miracle
Almost-break
Then unbreakable
Tell me
Who wants sensible
When this feels this incredible? (oh-oh)

[Chorus]
It’s that crazy love
Wild and undone
Laughing while the neighbors stare
Thinking “what are they on?”
We fight
Slam doors
Then pull each other close
Who else would I be stupid for?
Yeah
This crazy love
Is the only thing I’m sure of (only thing I’m sure of)''',
        ),
      ],
    ),
    Album(
      id: 'a9',
      title: 'In The Quiet',
      year: '2024',
      genre: 'Hip-Hop / Rap',
      description:
          'Des paroles percutantes sur le monde moderne, la technologie et la société, avec des beats urbains créés par l\'IA.',
      imagePath: 'asset/images/album4.jfif',
      gradientColors: ['#f15c42', '#14c13e'],
      songs: [
        Song(
          id: 's9_1',
          title: 'In the Quiet',
          duration: '3:28',
          genre: 'modern R&B, jazz-influenced',
          description: 'Critique de la société algorithmique et de ses effets.',
          lyrics: '''In The Quiet”
🎤 Lyrics

[Verse 1]
In the quiet… I hear you breathe
Soft rhythm… underneath
No spotlight… no disguise
Just your truth… in your eyes

Window open… midnight air
Moves the silence… through your hair
Every second… feels brand new
Like the world… begins with you

[Pre-Chorus]
Don’t say much… just stay close
Let the feeling… do the most
Hearts don’t lie… when they’re free
You and I… in between

[Chorus]
In the quiet… we come alive
No need to run… no need to hide
Every touch… slow and true
Feels like I was made for you

Hold the moment… don’t let go
Let it rise… let it flow
If this fades… I still knew
There was magic… in the quiet with you

[Verse 2]
Nylon strings… gently cry
Like your name… on my mind
Every chord… bends in blue
Every note… leads to you

Your shadow… on the wall
Says it all… says it all
No more games… no more lies
Just your soul… next to mine

[Pre-Chorus (Variation)]
Stay right here… don’t pull away
Let the night… make us stay
Every breath… draws me in
Like a song… on your skin

[Chorus (Lifted harmonies)]
In the quiet… we come alive
No need to run… no need to hide
Every touch… slow and true
Feels like I was made for you

Hold the moment… don’t let go
Let it rise… let it flow
If this fades… I still knew
There was magic… in the quiet with you

[Bridge (Emotional crescendo)]
If the morning breaks the spell…
I’ll remember this so well
Every glance… every flame
Still echoes in your name

[Break (breathy / close mic)]
Quiet… stay…
Don’t drift away…

[Final Chorus (Stripped → Full)]

In the quiet… we come alive
Even if we lose the light
Every touch… every move
Still belongs to me and you

Hold the moment… don’t let go
Even silence tells me so
If this fades… I still knew
There was magic… in the quiet with you

[Outro (whisper)]
…in the quiet…
…I found you…''',
        ),
        Song(
          id: 's9_2',
          title: 'Heart to Hear',
          duration: '4:22',
          genre: 'bossa nova, acoustic guitar, jazz',
          description:
              'La vie dans la rue et les rêves qui persistent malgré tout.',
          lyrics: '''[Verse 1]
You say my name so low
Like it might break in two
I keep your voice in my coat
Folded up next to you
Your truth comes out in shards
Mine leaks through the seams
But when you look at me that way
I know what silence means

[Pre-Chorus]
So talk to me slow
Don’t leave me guessing
I’m right here
I’m not second-guessing
Your hands say more
Than all these walls do
Come a little closer now
I’m leaning into you

[Chorus]
Heart to hear
Heart to hear
Say it clear
Say it clear
If your chest is shaking
Mine is too
Heart to hear
I’m listening to you

[Verse 2]
Last night you left the door
Half-way in the frame
A little rain on your sleeve
And fire in your name
You laughed like you knew
What I tried to hide
Then you touched my wrist
And pulled me back inside

[Pre-Chorus]
So talk to me slow
Don’t leave me guessing
I’m right here
I’m not second-guessing
Your hands say more
Than all these walls do
Come a little closer now
I’m leaning into you

[Chorus]
Heart to hear
Heart to hear
Say it clear
Say it clear
If your chest is shaking
Mine is too
Heart to hear
I’m listening to you
Solo guitar 
[Bridge]
Maybe we don’t need
Perfect words tonight
Just that trembling truth
In the middle of the light
One small beat of yes
One brave breath through
I’ll keep my whole heart open
If you do too

[Chorus]
Heart to hear
Heart to hear
Say it clear
Say it clear
If your chest is shaking
Mine is too
Heart to hear
I’m listening to you''',
        ),
        Song(
          id: 's9_2',
          title: 'Keep Your Faith',
          duration: '4:22',
          genre: 'Modern  R&B fingerstyle guitar',
          description:
              'La vie dans la rue et les rêves qui persistent malgré tout.',
          lyrics: '''[Verse 1]
Sunrise creeping through the blinds
Another day a brand new climb
Got that feeling deep inside
Gonna make it gonna ride

[Prechorus]
Yeah a little bit of magic
A little bit of tragic

[Chorus]
Keep your faith now keep it tight
Shine your light so super bright
Keep your faith keep it true
Good things gonna come to you

[Verse 2]
Road ahead it twists and turns
Lessons learned bridges burned
But every stumble every fall
Makes you stronger standing tall

[Bridge]
Doubts they whisper in your ear
Kick 'em out ban

Soloing
Chorus]
Keep your faith now keep it tight
Shine your light so super bright
Keep your faith keep it true
Good things gonna come to you
Chorus]
Keep your faith now keep it tight
Shine your light so super bright
Keep your faith keep it true
Good things gonna come to you


''',
        ),
        Song(
          id: 's9_2',
          title: "I'm Right Here",
          duration: '4:22',
          genre: 'bossa nova, acoustic jazz',
          description:
              'La vie dans la rue et les rêves qui persistent malgré tout.',
          lyrics: '''[Verse]
Let's not waste the moonlight
You're the one I want right now
So come on over
Won't you come closer

[Chorus]
Why would I ever leave
You are all that I need
Why would I ever go
You are my heart and soul
Baby
Don't you fear
I'm right here

[Verse 2]
You are not alone
You have got a home
You're never far away from me
No matter where you are
You are not alone

[Chorus]
Why would I ever leave
You are all that I need
Why would I ever go
You are my heart and soul
Baby
Don't you fear
I'm right here

SOLO GUITAR

[Bridge]
We can take our time
No need to rush
There's no one I'd rather be with but you
I'll always be here for you
You are not alone
You have got a home
You're never far away from me
No matter where you are
You are not alone
I'm right here

[Chorus]
Why would I ever leave
You are all that I need
Why would I ever go
You are my heart and soul
Baby
Don't you fear
I'm right here''',
        ),
        Song(
          id: 's9_2',
          title: 'Between Us',
          duration: '4:22',
          genre: 'modern R&B, jazz-inflected',
          description:
              'La vie dans la rue et les rêves qui persistent malgré tout.',
          lyrics: '''[Verse 1]
There’s a quiet in the room tonight
Soft glow in your eyes, low light
No need for words, you read my mind
In your silence… I unwind

Your fingers trace where I’ve been hurt
Like you see through every word
Every doubt I tried to hide
Melts away when you’re by my side

[Pre-Chorus]
Don’t move too fast… let it breathe
This kind of love… comes quietly
Every second… pulls me in
Like a tide beneath my skin

[Chorus]
Let it stay slow between us
Don’t let the world rush through us
Every touch feels like truth
Every breath pulls me to you

Stay right here… don’t break the moment
Hearts wide open… never forced it
If this fades… I still know
We had something rare and slow

[Verse 2]
Muted bass in the background plays
Like our hearts in a gentle sway
Rhodes chords fall like midnight rain
Soft and warm… ease the pain

Your voice low like a secret call
Saying things without saying at all
In this space… we come alive
No disguise… no need to hide

[Pre-Chorus (Variation)]
Hold me close… not too tight
Let it drift… let it rise
Every feeling… finds its place
In the rhythm of your grace

[Chorus (Lifted)]
Let it stay slow between us
Don’t let the world rush through us
Every touch feels like truth
Every breath pulls me to you

Stay right here… don’t break the moment
Hearts wide open… never forced it
If this fades… I still know
We had something rare and slow

[Bridge (Emotional lift)]
If tomorrow takes you away
I’ll replay every note we made
Every look… every sigh
Still echoes deep inside

[Break (soft / breathy)]
Slow… don’t let it go…
Slow… just let it flow…

[Final Chorus (Stripped → Full)]
Let it stay slow between us
Even if time betrays us
Every touch… every move
Still belongs to me and you

Stay right here… don’t break the moment
Even silence feels like poetry
If this ends… I still know
We found something rare… and slow

[Outro (close mic / whisper)]
…just let it stay slow…
…between us…''',
        ),
        Song(
          id: 's9_2',
          title: 'One Line With You',
          duration: '4:22',
          genre: 'bossa nova, jazz, fingerstyle',
          description:
              'La vie dans la rue et les rêves qui persistent malgré tout.',
          lyrics: '''[Verse 1]
One line with you
Can crack my whole day open
One look from you
And I’m already broken
I save your name
Like a match in my pocket
One small spark
And I can’t stop it

[Pre-Chorus]
Say it once
And I’m all in
Come a little closer
Let the wave begin

[Chorus]
One line with you
And I come back
One line with you
And I can’t act
Say my name
I’m right there too
One line with you
One line with you

[Verse 2]
Your laugh cuts through
Like a hook in the hallway
Your hands say more
Than the things you won’t say
I try to play cool
But you know the truth
I fold real fast
When it’s just me and you

[Pre-Chorus]
Say it once
And I’m all in
Come a little closer
Let the wave begin

[Chorus]
One line with you
And I come back
One line with you
And I can’t act
Say my name
I’m right there too
One line with you
One line with you
Solo guitar 
[Bridge]
I was doing fine
Then you pulled me under
Soft little words
Hit like rolling thunder
If you want me near
Just leave the light on
I’m already there
When the night is gone

[Chorus]
One line with you
And I come back
One line with you
And I can’t act
Say my name
I’m right there too
One line with you
One line with you''',
        ),
        Song(
          id: 's9_2',
          title: 'First Light',
          duration: '4:22',
          genre: 'acoustic R&B, fingerstyle, jazz',
          description:
              'La vie dans la rue et les rêves qui persistent malgré tout.',
          lyrics: '''[Verse]
Sun peeks over the dirty city
Another day another dollar another pity
My old alarm clock screamin a banshee wail
Got no time for breakfast no time to fail

[Prechorus]
Coffee strong black as night
Gotta get this day just right

[Chorus]
First light first fight gotta make it happen
First light first flight no time for nappin
Yeah first light new day gonna break on through
First light tell me whatcha gonna do

[Verse 2]
Bus stop blues the same old faces
Everyone rushing to their designated places
Headphones on world off just the beat
Tryna keep my cool try to be discreet

[Prechorus]
Coffee strong black as night
Gotta get this day just right

[Chorus]
First light first fight gotta make it happen
First light first flight no time for nappin
Yeah first light new day gonna break on through
First light tell me whatcha gonna do''',
        ),
        Song(
          id: 's9_2',
          title: 'Cold Hands',
          duration: '4:22',
          genre: 'acoustic waltz, fingerstyle guitar',
          description:
              'La vie dans la rue et les rêves qui persistent malgré tout.',
          lyrics: '''[Verse 1]
I fold my hands
Like I don't care
Let you walk by
Like I'm not there

My face says fine
My knees say no
I got that look
I learned to show

[Pre-Chorus]
I laugh a little too late
I keep my eyes straight ahead
You read me quick
You read me quick

I play it smooth
I play it dead
But I'm on fire
In my chest

[Chorus]
I play cool, I play cool
(Play cool, play cool)
Heart on ice, but I break the rules
I play cool, I play cool
(Play cool, play cool)
You hit my name and I lose my cool

[Verse 2]
I lean on walls
Like I belong
Say one small thing
Then sing it wrong

I check my phone
Just to look busy
Act like your laugh
Don't hit me dizzy

[Pre-Chorus]
I laugh a little too late
I keep my eyes straight ahead
You read me quick
You read me quick

I play it smooth
I play it dead
But I'm on fire
In my chest

[Chorus]
I play cool, I play cool
(Play cool, play cool)
Heart on ice, but I break the rules
I play cool, I play cool
(Play cool, play cool)
You hit my name and I lose my cool

[Bridge]
If I stand still
You might see
How bad I want
You next to me

So I bite back
And bite back hard
Try to be calm
It goes too far

[Final Chorus]
I play cool, I play cool
(Play cool, play cool)
Heart on ice, but I break the rules
I play cool, I play cool
(Play cool, play cool)
You hit my name and I lose my cool

I play cool, I play cool
(Play cool, play cool)
I act fine, but I feel you through
I play cool, I play cool
(Play cool, play cool)
One little glance and I lose my cool''',
        ),
        Song(
          id: 's9_2',
          title: 'Yesterday night',
          duration: '4:22',
          genre: 'acoustic R&B, jazz, fingerstyle',
          description:
              'La vie dans la rue et les rêves qui persistent malgré tout.',
          lyrics: '''[Verse 1]
You left your cup by the sink
Still wet from the rain
I saw your note on the fridge
One line with your name
The room held still
Like it knew what it lost

[Pre-Chorus]
And I kept the door cracked open
Like you might come back
I kept your shoes by the mat
Just in case

[Chorus]
Yesterday night, yesterday night
You were right here, right here
Yesterday night, yesterday night
Now the floor feels weird
Yesterday night, yesterday night
I was yours, you were mine
(you were mine)
Yesterday night
Still burns in my mind

[Verse 2]
Your scarf on the chair
Your laugh in the hall
Half of my heart
Still waits by the wall
I made tea for two
Then I let it go cold

[Pre-Chorus]
And I keep your song on repeat
Like a spell I can’t break
Every small thing in this place
Says your name

[Chorus]
Yesterday night, yesterday night
You were right here, right here
Yesterday night, yesterday night
Now the floor feels weird
Yesterday night, yesterday night
I was yours, you were mine
(you were mine)
Yesterday night
Still burns in my mind

[Bridge]
If you come back
I won’t act tough
I’ll just stand there
And open up
For one more look
One more minute
One more chance
To live in it
Solo guitar 
[Chorus]
Yesterday night, yesterday night
You were right here, right here
Yesterday night, yesterday night
Now the floor feels weird
Yesterday night, yesterday night
I was yours, you were mine
(you were mine)
Yesterday night
Still burns in my mind''',
        ),
        Song(
          id: 's9_2',
          title: 'After Midnight',
          duration: '4:22',
          genre: 'neo-soul, smooth jazz',
          description:
              'La vie dans la rue et les rêves qui persistent malgré tout.',
          lyrics: '''[Verse 1]
Low light… dancing on your skin
Slow wine… let the night begin
No words… we don’t need to speak
Your eyes… say you’re falling deep

Breath close… I can feel your heart
Time slows… when we’re in the dark
One touch… and the world fades out
Right here… there’s no room for doubt

[Pre-Chorus]
Don’t rush… let it linger
Your love… like a whisper
Every second… pulls me under
We don’t need… no other

[Chorus]
Stay with me… after midnight
Where the silence feels so right
Every heartbeat… every sigh
Feels like love we can’t deny

Hold me close… don’t let go now
We don’t need to ask how
In this moment… we’re alive
Just you and I… after midnight

[Verse 2]
Soft chords… playing in the air
Your soul… got me unaware
Slide slow… like a velvet line
Your love… got me losing time

Fingertips… tracing every scar
Healing things… we don’t say out loud
If this night… is all we own
I don’t mind… just don’t go

[Pre-Chorus (Variation)]
No fear… when you’re near me
So clear… how you see me
Every shadow… fades to color
We don’t need… another

[Chorus (Lifted harmonies)]
Stay with me… after midnight
Where the silence feels so right
Every heartbeat… every sigh
Feels like love we can’t deny

Hold me close… don’t let go now
We don’t need to ask how
In this moment… we’re alive
Just you and I… after midnight

[Bridge (Emotional crescendo)]
If the morning steals this away…
I’ll still feel you in every note we played
Every touch… every breath we shared
Still lingers… like you’re right here

[Break (soft, breathy)]
Stay… don’t fade…
Stay… don’t fade…

[Final Chorus (Stripped then full)]
Stay with me… after midnight
Even when we lose the light
If it’s only for tonight…
Let it be… real this time

Hold me close… don’t let go nows
Say my name… don’t slow down
In this moment… we’re alive
Just you and I… after midnight

[Outro (whisper / close mic)]
(after midnight…)
…still feels like you’re mine…''',
        ),
      ],
    ),
  ];

  static List<Song> getAllSongs() {
    List<Song> all = [];
    for (var album in albums) {
      all.addAll(album.songs);
    }
    return all;
  }

  static Album? findAlbumBySong(String songId) {
    for (var album in albums) {
      for (var song in album.songs) {
        if (song.id == songId) return album;
      }
    }
    return null;
  }
}
