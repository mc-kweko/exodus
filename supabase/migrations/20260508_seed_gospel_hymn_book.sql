begin;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (1, 'All Hail the Power of Jesus'' Name', 'Miles Lane S.S.203 C.M.', 'ALL HAIL the power of Jesus'' name! Let angels prostrate fall: Bring forth the royal diadem, And crown Him Lord of all.

Let high-born seraphs tune the lyre, And as they tune it, fall Before His face who formed their choir, And crown Him Lord of all.

Ye souls redeemed of Adam''s race, Ye ransomed from the Fall. Hail Him who saved you by His grace, And crown Him Lord of all.

Ye saints whose love can ne''er forget The wormwood and the gall, Go spread your trophies at His feet, And crown Him Lord of all.

O soon with yonder sacred throng We at His feet shall fall; Join in the everlasting song, And crown Him Lord of all.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (2, 'He Tells Me Words Whereby I''m Saved', 'Ninety and Nine. S.S.97 P.M.', 'HE TELLS me words whereby I''m saved, He points to something done, Accomplished on Mount Calvary By His beloved Son, In which no works of mine have place, Else grace with works is no more grace.

Believing this, how can I wait, And ask what shall I do To make His gift more sure to me, His loving words more true? Since works of mine have here no place, Else grace with works is no more grace.

Ah, no! it is His finished work On which my soul relies; And if my unbelieving heart Its preciousness denies, That works of mine might have a place, Then grace with works is no more grace.

But in that He is raised on high, Who came our sins to bear, I know that I am seen of God In oneness with Him there; Where not a spot His eye can trace, Not aught that mars His work of grace.

O wondrous words! O precious work, By which the soul is saved! And Thou who did''st it, blessed Lord, Hast in my heart engraved A Name which must all names displace With me, a lost one, saved by grace.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (3, 'None but Christ', 'Sigismund. B.H.B.111 8-7-8-7', 'None but Christ; His merit hides me, He was faultless - I am fair. None but Christ; His wisdom guides me; He was outcast - I''m His care.

None but Christ; His spirit seals me, Gives me freedom, with control; None but Christ; His bruising heals me, And His sorrow soothes my soul.

None but Christ; His life sustains me, Strength and song to me He is; None but Christ! His love constrains me, He is mine and I am His.

His while living - His though dying - His at judgment''s solemn tryst, E''en in heaven on Him relying, I will boast of "NONE BUT CHRIST".', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (4, 'A Little While', 'Follow Me. R.S.384 or Giessen. B.H.B.14 8''s', '"A LITTLE while" - our Lord shall come, And we shall wander here no more; He''ll take us to our Father''s home, Where He for us hath gone before; To dwell with Him, to see His face, And sing the glories of His grace.

"A little while" â€“ He''ll come again! Let us the precious hours redeem. Our only grief to give Him pain, Our joy to serve and follow Him. Watching and ready may we be, As those who long their Lord to see.

"A little while" â€“ ''twill soon be past! Why should we shun the shame and cross? O let us in His footsteps haste, Counting for Him all else but loss! O how will recompense His smile, The sufferings of this "little while!"

"A little while" â€“ come, Saviour, come, For Thee Thy Church has tarried long; Take Thy poor wearied pilgrims home, To sing the new eternal song. To see Thy glory, and to be In everything conformed to Thee.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (5, 'I Am Thine, O Lord', 'Draw me Nearer. B.H.B.329 P.M.', 'I AM Thine, O Lord; I have heard Thy voice, And it told Thy love to me: But I long to rise in the arms of faith, And be closer drawn to Thee.

Draw me nearer, nearer blessed Lord, To the cross where Thou hast died. Draw me nearer, nearer, nearer blessed Lord, To Thy precious bleeding side.

Consecrate me now to Thy service, Lord, By the power of grace divine; Let my soul look up with a steadfast hope, And my will be lost in Thine.

Oh, the pure delight of a single hour, That before Thy throne I spend, When I kneel in prayer, and with Thee, my God, I commune as friend with friend.

There are depths of love that I cannot know Till I cross the narrow sea; There are heights of joy that I may not reach Till I rest in peace with Thee.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (6, 'God in Mercy Sent His Son', 'I am coming to the Cross. S.S.477 7''s', 'GOD in mercy sent His Son To a world by sin undone, Jesus Christ was crucified â€“ ''Twas for sinners Jesus died. O, the glory of the grace Shining in the Saviour''s face, Telling sinners from above, "God is light, and God is love."

Sin and death no more shall reign, Jesus died, and lives again! In the glory''s highest height â€“ See Him God''s supreme delight.

All who in His name believe Everlasting life receive; Lord of all is Jesus now, Every knee to Him must bow.

Christ the Lord will come again, He who suffered once will reign. Every tongue at last shall own, "Worthy is the Lamb," alone.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (7, 'Behold the Lamb of God', 'Calvary. B.H.B.30 P.M.', 'BEHOLD, behold the Lamb of God â€“ on the cross! For us He shed His precious blood â€“ on the cross! Oh, hear the strange expiring cry â€“ "Eli lama sabachthani!" Draw near and see the Saviour die â€“ on the cross.

See, see His arms extended wide â€“ on the cross; Behold His bleeding hands and side â€“ on the cross; The sun withholds his rays of light, The heavens are clothed in shades of night, While Jesus wins the glorious fight â€“ on the cross.

Come, sinners, see Him lifted up â€“ on the cross. He drinks for you the bitter cup â€“ on the cross. To heaven He turns His languid eyes, "''Tis finished," now the Conqueror cries, Then bows His sacred head and dies â€“ on the cross.

And now the mighty deed is done - on the cross; The battle''s fought, the vict''ry''s won - on the cross. The rocks do rend, the mountains quake, While Jesus doth atonement make, While Jesus suffers for our sake - on the cross.

Where''er I go I''ll tell the story of the cross! In nothing else my soul shall glory - save the Cross. Yes, this my constant theme shall be, Through time and in eternity, That Jesus conquered death for me - on the cross.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (8, 'There is a Name I Love to Hear', 'Belmont B.H.B.285 C.M.', 'There is a name I love to hear. I love to speak its worth; It sounds like music in my ear, The sweetest name on earth.

It tells me of a Saviour''s love, Who died to set me free; It tells me of His precious blood, The sinner''s perfect plea.

It tells of One whose loving heart Can feel my deepest woe, Who in my sorrow bears a part That none can bear below.

It bids my trembling heart rejoice, It dries each rising tear, It tells me in "a still small voice" To trust, and not to fear.

Jesus! the name I love so well, The name I love to hear! No saint on earth its worth can tell, No heart conceive how dear.

This name shall shed its fragrance still Along this thorny road, Shall sweetly smooth the rugged hill That leads me up to God.

And there with all the blood-bought throng, From sin and sorrow free, I''ll sing the new eternal song Of Jesus'' love for me.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (9, 'Till He Come', 'Wells. B.H.B.356, 7''s', '"TILL He come!" - Oh, let the words Linger on the trembling chords; Let the "little while" between In their golden light be seen; Let us think, how heaven and home Lie beyond that "Till He come!"

When the weary ones we love Enter on their rest above, When their words of love and cheer Fall no longer on our ear, Hush! be every murmur dumb, It is only "Till He come!"

Clouds and darkness round us press. Would we have one sorrow less? All the sharpness of the cross, All that tells the world is loss, Death and darkness and the tomb, Pain us only "Till He come!"

See the feast of love is spread, Drink the wine and eat the bread. Sweet memorials, till the Lord Call us round His heavenly board. Some from earth, from glory some, Severed only "Till He come!"', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (10, 'Whosoever Will', 'Whosoever will. R.S.93', 'WHOSOEVER heareth, shout, shout the sound, Send the blessed tidings all the world around; Spread the joyful news wherever man is found, "Whosoever will may come."

"Whosoever will, whosoever will," Send the proclamation over vale and hill; ''Tis a loving Father calls the wanderer home, "Whosoever will may come."

Whosoever cometh need not delay; Now the door is open, enter while you may; Jesus is the true, the only living way, "Whosoever will may come."

"Whosoever will," the promise is secure; "Whosoever will," for ever shall endure; "Whosoever will," ''tis life for evermore; "Whosoever will may come."', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (11, 'By Faith I See My Saviour Dying', 'On the Cross. B.H.B.30', 'BY FAITH I see my Saviour dying on the tree; To every nation He is crying, â€œLook to Me!â€ He bids the guilty now draw near â€“ Repent, believe, dismiss their fear; Hark! hark! what precious words I hear! Mercyâ€™s free.

Did Christ when I was sin pursuing, pity me? And did He snatch my soul from ruin; can it be? Oh, yes He did salvation bring; He is the Prophet, Priest, and King, And now my happy soul shall sing; Mercyâ€™s free.

Jesus the Mighty God has spoken unto me, Now all my chains of sin are broken â€“ I am free. Soon as I in His name believed, The Holy Spirit I received; And Christ from death my soul retrieved; Mercyâ€™s free.

And every moment Christ is precious unto me, Jehovah still my soul refreshes, Mercyâ€™s free. None can describe the bliss I prove While through the wilderness I rove; All may enjoy the Saviourâ€™s love; Mercyâ€™s free.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (12, 'I Love to Tell the Story', 'I love to tell. S.S.46. 7-6', 'I LOVE to tell the story of unseen things above, Of Jesus and His glory, of Jesus and His love: I love to tell the story, because I know itâ€™s true; It satisfies my longings, as nothing else would do. I love to tell the story; â€™Twill be my theme in glory To tell the old, old story, Of Jesus and His love.

I love to tell the story; more wonderful it seems Than all the golden fancies of all our golden dreams; I love to tell the story, it did so much for me, And that is just the reason I tell it now to thee.

I love to tell the story, â€™tis pleasant to repeat, What seems each time I tell it more wonderfully sweet: I love to tell the story, for some have never heard The message of salvation from Godâ€™s own Holy Word.

I love to tell the story, for those who know it best Seem hungering and thirsting to hear it like the rest; And when in scenes of glory I sing the new, new song, â€™Twill be the old, old story that I have loved so long.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (13, 'Happy Day', 'Happy Day. E.H.B.123 p.M.', 'My God, I have found the thrice blessed ground, Where life and where joy and true comfort abound. Happy day, happy day, Happy day, happy day, When Jesus my Saviour My sins washed away.

â€™Tis found in the blood of Him who once stood My refuge and safety, my surety with God.

He bore on the tree the sentence for me, And now both the surety and sinner are free;

Accepted I am in the once-offered Lamb; It was God who Himself had devised the plan.

And though here below, â€™mid sorrow and woe, My place is in heaven with Jesus I know.

And this I shall find, for such is His mind Heâ€™ll not be in glory, and leave me behind.

For soon He will come and take me safe home And make me to sit with Himself on His throne.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (14, 'Safe in the Arms of Jesus', 'Safe in the arms. S.S.57 7-6', 'SAFE in the arms of Jesus, Safe on His gentle breast, There by His love o''ershadowed, Sweetly my soul shall rest. Hark! ''tis the voice of angels, Borne in a song to me, Over the fields of glory, Over the jasper sea.

Safe in the arms of Jesus, Safe from corroding care, Safe from the world''s temptations, Sin cannot harm me there. Free from the blight of sorrow, Free from my doubts and fears, Only a few more trials, Only a few more tears!

Jesus, my heart''s dear refuge, Jesus has died for me; Firm on the Rock of Ages Ever my trust shall be. Here let me wait with patience, Wait till the night is o''er, Wait till I see the morning Break on the golden shore.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (15, 'Onward! Upward! Homeward!', 'Onward to the glory S.S.507. 6-5', 'Onward! upward! homeward! Joyfully I flee From the world of sorrow, With my Lord to be; Onward to the glory, upward to the prize; Homeward to the mansions far above the skies

Onward! upward! homeward! Here I find no rest; Treading o''er the desert Which my Saviour pressed.

Onward! upward! homeward! I shall soon be there; Soon its joys and pleasures I through grace shall share.

Onward! upward! homeward! Come along with me; Ye who love the Saviour Bear me company.

Onward! upward! homeward! Press with vigour on; Yet, "a little while," And the race is won!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (16, 'Just as Thou Art', 'Take me as I am. S.S.476. 8-8-8-6', 'JUST as Thou art â€“ without one trace Of love, or joy, or inward grace. Or meetness for the heavenly place â€“ O guilty sinner, come!

Burdened with guilt, would''st thou be blest? Trust not the world â€“ it gives no rest; Christ brings relief to hearts oppressed. O weary sinner, come!

Come leave thy burden at the Cross; Count all thy gains but empty dross; My grace repays all earthly loss â€“ O needy sinner, come!

Come hither, bring thy boding fears, Thy aching heart, thy bursting tears; ''Tis mercy''s voice salutes thine ears â€“ O trembling sinner, come!

"The Spirit and the Bride say, Come," Rejoicing saints re-echo, Come; Who faints, who thirsts, who will may come â€“ The Saviour bids thee Come.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (17, 'When the Saviour Said ''Tis Finished''', 'Rousseau. R.S.131. 8-7', 'When the Saviour said, "''Tis finished," Everything was fully done, Done as God Himself would have it â€“ Christ the victory fully won. Vain and futile the endeavour To improve or add thereto; God''s free grace is thus commended To "believe" and not to "do".

All the doing is completed, Now ''tis "look, believe, and live;" None can purchase his salvation, Life''s a gift that God does give; Grace through righteousness is reigning, Not of works lest man should boast; Man must take the mercy freely, Or eternally be lost.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (18, 'A Debtor to Mercy Alone', 'Whitchurch. B.H.B.7. 8''s', 'A DEBTOR to mercy alone Of covenant mercy I sing, Nor fear with God''s righteousness on, My person and offering to bring; The terrors of law and of God With me can have nothing to do; My Saviour''s obedience to blood Hides all my transgressions from view.

The work which His goodness began The arm of His strength will complete, His promise is "Yea, and Amen," And never was forfeited yet; Things future, nor things that are now, Not all things below or above, Can make Him His promise forego, Or sever my soul from His love.

My name from the palms of His hands Eternity will not erase! Impressed on His heart it remains In marks of indelible grace. Yes, I to the end will endure, As sure as the earnest is given â€“ More happy, but not more secure, The glorified spirits in heaven.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (19, 'Come to the Saviour', 'I do believe it. R.S.226. P.M.', 'Come to the Saviour â€“ come to the Saviour! Thou sin-stricken offspring of man! He left His throne above To reveal His wondrous love, And to open a fountain for sin.

Why dost thou linger? Why dost thou linger? Oh, when wilt thou haste to be saved? Thy time is flying fast, And thy day will soon be past, Oh, arouse thee, and come to be saved!

Pardon is offered â€“ pardon is offered; A pardon full, present, and free; Thy mighty debt was paid When on Calvary Jesus died, To atone for a rebel like thee.

Come to the Fountain â€“ come to the Fountain, The Fountain which cleanses the soul; ''Tis cleansing far and near, And its streams are flowing here; Oh believe it and thou art made whole.

I do believe it! I do believe it! I''m saved by the blood of the Lamb; My happy soul is free, For the Lord has pardoned me, Hallelujah to Jesus'' name!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (20, 'We''re a Pilgrim Band', 'Resolution. B.H.B.314. P.M.', 'WE''RE a pilgrim band in a stranger land Who are marching from Calvary; Where the wondrous Cross, with its gain and loss Is the sum of our history. There we lost our stand in a death- doomed land. As children of wrath by the Fall; There we gained a place, as heirs of grace, At the feast in the heavenly hall.

So we sing while we haste O''er the wide world''s waste, Of our home by the crystal sea, Where the waving palm, And the swelling psalm, Fill the air of eternity.

We read of our guilt in the blood that was spilt, And we weep o''er the crimson flow; But we joy in the grace of the unveiled face Of a Father here below. And as sons of God, redeemed by blood, We hasten from Egypt away, We cross the sand to the pleasant land And the joys of an endless day.

Our home is with God and the path has been trod By the faithful of ages all. And us he will bring, as on eagle''s wing, To our place in the marriage hall.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (21, 'This World is a Wilderness Wide', 'Ebenezer. B.H.B.78. 8''s', 'THIS world is a wilderness wide; I have nothing to seek or to choose, I''ve no thought in the waste to abide, I''ve nought to regret or to lose.

The path where my Saviour is gone Has led up to His Father and God â€“ To the place where He''s now on the throne, And His strength shall be mine on the road.

With Him shall my rest be on high, When in holiness bright I sit down â€“ In the joy of His love ever nigh â€“ In the peace that His presence shall crown.

''Tis the TREASURE I''ve FOUND in HIS LOVE That has made me a pilgrim below; And ''tis there when I reach Him above, As I''m known, all His fulness I''ll know.

And Saviour ''tis Thee from on high I await till the time Thou shall come To take him Thou hast led by Thine eye, To Thyself in Thine heavenly home.

Till then ''tis the path Thou hast trod, My delight and my comfort shall be; I''m content with Thy staff and Thy rod, Till with Thee all Thy glory I see.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (22, 'Jesus I Am Never Weary', 'Balm. B.H.B.113. 8-7-4', 'JESUS I am never weary Looking on Thy cross and shame; Gazing there I seem so near Thee, Dear to me each throb of pain. Ever near Thee, Ling''ring here I would remain.

Little cared I for the anguish Of Thy bitter, bitter cry; Left alone, O Lord, to languish, None to share Thy parting sigh. All forsaken; Left alone, O Lord, to die.

Precious Saviour! I have found Thee All my utmost need required; In Thyself, O Lord, Thou''st found me All Thy loving heart desired. I would praise Thee From my soul by love inspired.

All my sins were laid upon Thee, All my guilt was on Thee laid, For the blood of Thine atonement All my utmost debt has paid. Blessed Saviour, I believe, for thou hast said.

Both Thine arms are clasped around me And my head is on Thy breast; For my weary soul has found Thee Such a perfect, perfect rest. Blessed Saviour, Now I know that I am blest.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (23, 'Come Ye Sinners', 'Dismissal. R.S.945. 8-7-4', 'COME ye sinners, poor and wretched, Weak and wounded, sick and sore, Jesus ready stands to save you, Full of pity, joined with power; He is able, He is willing, doubt no more.

Ho! ye needy, come and welcome, God''s free bounty glorify; True belief and true repentance, Every grace that brings us nigh Without money, Come to Jesus Christ and buy.

Let not conscience make you linger, Nor of fitness fondly dream; All the fitness He requireth Is to know your need of Him. This He gives you; ''Tis the Spirit''s rising beam.

Come, ye weary, heavy laden, Lost and ruined by the Fall; If you tam till you''re better, You will never come at all. Not the righteous â€“ Sinners, Jesus came to call.

Agonizing in the garden, Lo! your Maker prostrate lies; On the bloody tree behold Him! Hear Him cry before He dies, "It is finished!" Sinner, will not this suffice?

Lo! th'' Incarnate God, ascended, Pleads the merit of His blood. Venture on Him, venture wholly, Let no other trust intrude. None but Jesus Can do helpless sinners good.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (24, 'No Condemnation', 'St. Peter. B.H.B.79. C.M.', '"NO condemnation!" - O my soul, ''Tis God that speaks the word - Perfect in comeliness art Thou In Christ thy risen Lord.

In Heaven His blood for ever speaks In God the Father''s ear; His Church, the jewels on His heart, Jesus will ever bear.

"No condemnation!" precious word! Consider it, my soul; Thy sins were all on Jesus laid, His stripes have made thee whole.

Teach us, O God, to fix our eyes On Christ, the spotless Lamb; So shall we love Thy gracious will, And glorify Thy name.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (25, 'Passing Onward', 'Hark, the Gospel. R.S.212', 'PASSING onward, quickly passing, Yes, but whither, whither bound? Is it to the many mansions, Where eternal rest is found? Passing onward - Yes, but whither, whither bound?

Passing onward, quickly passing, Nought the wheels of time can stay! Sweet the thought that some are going To the realms of perfect day. Passing onward - Christ their leader - Christ their way.

Passing onward, quickly passing, Many on the downward road, Careless of their soul''s salvation, Heeding not the call of God. Passing onward - Trampling on the Saviour''s blood.

Passing onward, quickly passing, Time its course will quickly run; Still we hear the fond entreaty Of the ever-gracious One - "Come and welcome. ''Tis by ME that life is won."', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (26, 'O Christ What Burdens Bow''d Thy Head', 'St. Marnock''s. B.H.B.176 or, O Christ what. S.S.128. 8-6', 'O CHRIST what burdens bow''d Thy head! Our load was laid on Thee! Thou stoodest in the sinner''s stead - To bear all ill for me; A Victim led, Thy blood was shed; Now there''s no load for me.

Death and the curse were in our cup - O Christ ''twas full for Thee; But thou hast drained the last dark drop, ''Tis empty now for me. Thine own free will bore all the ill, Now life and peace for me.

Jehovah bade His sword awake, O Christ it woke ''gainst Thee; Thy blood the flaming blade must slake, Thy heart its sheath must be; ALL for my sake, my peace to make; Now sleeps that sword for me.

The tempest''s awful voice was heard, O Christ, it broke on Thee! Thine open bosom was my ward, It braved the storm for me. Thy form was scarr''d, Thy visage marr''d, Now cloudless peace for me.

For me, Lord Jesus, Thou hast died, And I have died in Thee; Thou''rt risen, my bands are all untied, And now Thou liv''st in me. The Father''s face, of radiant grace, Shines now in light on me.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (27, 'A Mind at Perfect Peace with God', 'Sacra. B.H.B.6. C.M.', 'A MIND at "perfect peace" with God, O, what a word is this! A sinner reconciled through blood:- This, this, indeed, is peace.

By nature and by practice far, How very far from God! Yet now by grace brought nigh to Him, Through faith in Jesus'' blood.

So nigh, so very nigh to God, I cannot nearer be; For in the person of His Son I am as near as He.

So dear, so very dear to God, More dear I cannot be, The love wherewith He loves the Son, Such is His love for me.

Why should I ever careful be, Since such a God is mine? He watches o''er me night and day, And tells me Mine is thine.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (28, 'Not All the Gold of All the World', 'The Auld House. S.V.72. C.M.D.', 'NOT all the gold of all the world And all its wealth combined, Could give relief, or comfort yield To one distracted mind; ''Tis only to the precious blood Of Christ the soul can fly, There only can the sinner find A flowing, full supply.

O joyful news! O happy news! The precious, precious blood Of Christ can bring the sinner nigh, And give him "peace with God."

Was it for gold the dying thief, The malefactor craved? Ah, no! ''twas Christ, and faith in Him That malefactor saved! ''Twas faith in Him who bleeding hung A victim by his side; "O Lord, remember me," he said, "I will," he heard, and died.

Oh, what can equal joy divine? And what can sweeter be Than knowing that the soul is safe For all eternity? Safe in the Lord, without a doubt, By virtue of the blood; For nothing can destroy the life That''s hid with Christ in God.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (29, 'O Happy Day', 'O Happy Day. B.H.B.188 L.M.', 'O HAPPY day that fixed my choice On Thee my Saviour and my God, Well may this glowing heart rejoice, And tell its raptures all abroad.

Happy day! happy day! When Jesus washed my sins away; He taught me how to watch and pray, And live rejoicing every day.

''Tis done - the great transaction''s done: I am my Lord''s and He is mine; He drew me and I followed on, Charm''d to confess the voice Divine.

Now rest, my long-divided heart, Fix''d on this blissful centre, rest; Nor ever from my Lord depart, With Him of every good possessed.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (30, 'My Soul is Now United', 'You shall give Him glory: or, I love to tell. S.S.46 P.M.', 'My soul is now united To Christ the living Vine; His grace I long have slighted, But now I know Him mine. I was to God a stranger, Till Jesus took me in; He freed my soul from danger, And pardon''d all my sin.

You shall give Him glory, And I will give Him glory; We all shall give Him glory, For glory is His due.

Soon as my all I ventur''d On the atoning blood, The Holy Spirit enter''d And I was born of God. Now Christ is my salvation - What can I covet more? I fear no condemnation, My Father''s wrath is o''er.

By floods and flames surrounded, I now my way pursue; Nor shall I be confounded With glory in my view; I taste a heavenly pleasure, And need not fear a frown. Christ is my joy and treasure, My glory and my crown.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (31, 'Nothing Either Great or Small', 'Hold the fort. S.S.669. P.M.', 'Nothing, either great or small, Nothing, sinner, no; Jesus did it, did it all, Long, long ago.

"It is finished!" yes, indeed, Finished every jot; Sinner, this is all you need; Tell me is it not?

When He from His lofty throne Stooped to do and die, Everything was fully done. Hearken to His cry.

Weary, working, plodding one, Wherefore toil you so? Cease your doing, all was done Long, long ago.

Till to Jesus Christ you cling By a simple faith, "Doing" is a deadly thing. "Doing" ends in death.

Cast your deadly "doing" down, Down at Jesus'' feet; Stand in Him, in Him alone, Gloriously complete.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (32, 'Through My Hand No Nail is Driven', 'Only waiting. S.S.1029. or German Evening Hymn R.S.445.', 'THROUGH my hand no nail is driven, On my brow no thorns are worn, In my side there is no spear-wound â€“ Jesus all my sins hath borne.

His the nails relentless driven, Mine the peace by Him procured; For this soul with sin so burdened, Freed in mercy â€“ love allured.

His the crown of thorns sharp-piercing, Mine the peace for aye to last; Mine the crown of fadeless glory At His blessed feet to cast.

His the spear His dear side wounding, Mine the peace with God thus made, Sinless He â€“ and yet sin-bearing â€“ All our sins on Him were laid.

''Neath thy cross I stand and worship, Suffering man, yet conquering God! Resting on Thy death-atonement, Weary, I lay down my load.

Cease, my soul, thy restless striving: Christ''s atoning work is done; Seek to run the race with patience, At the cross in faith begun.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (33, 'The Veil is Rent', 'St.Peter. B.H.B.283. C.M.', 'The veil is rent! our souls draw near Unto the throne of grace; The merits of the Lord appear, They fill the holy place.

His precious blood has spoken there, Before and on the throne; And His own wounds in heaven declare Th'' atoning work is done.

"''Tis finished!" on the cross, He said, In agonies and blood; ''Tis finished! now He lives to plead Before the face of God.

''Tis finished! here the souls have rest, His work can never fail; By Him, our Sacrifice and Priest, We pass within the veil.

Within the holiest of all, Cleansed by His precious blood, Before the throne we prostrate fall, And worship Thee, O God.

Boldly the heart and voice we raise, His blood, His name our plea; Assured our prayers and songs of praise Ascend by Christ to Thee.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (34, 'There is a Fountain', 'There is a fountain S.S.129 or, I do believe. R.S.137. C.M.', 'There is a fountain filled with blood, Drawn from Immanuel''s veins. And sinners plunged beneath that flood Lose all their guilty stains.

The dying thief rejoiced to see That fountain in his day, And there have I, though vile as he, Washed all my sins away.

Dear, dying Lamb! Thy precious blood Shall never lose its power Till all the ransom''d Church of God Be saved to sin no more.

E''er since by faith I saw the stream Thy wounds supplied for me. Redeeming love has been my theme And shall for ever be.

Soon, in a nobler, sweeter song I''ll sing Thy power to save. No more with lisping, stammering tongue But conqueror o''er the grave.

Lord, I believe Thou hast prepared (Unworthy though I be) For me a blood-bought, free reward, A golden harp for me.

''Tis strung and tuned for endless years, And formed by power divine, To sound in God the Father''s ears No other name but Thine.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (35, 'There is Life Through a Look', 'Life in a look. S.S 123. P.M.', 'There is life through a look at the Crucified One; There is life at this moment for thee; Then look, sinner, look unto Him, and be saved â€“ Unto Him that was nail''d to the tree.

It is not thy tears of repentance, nor prayers, But the blood that atones for the soul On Him, then, who shed it thou mayest at once Thy weight of iniquities roll.

His anguish of soul on the cross hast thou seen â€“ His cry of distress hast thou heard? Then, why, if the terrors of wrath He endured, Should pardon to thee be deferred?

"We are healed by His stripes," Would''st thou add to the word? And He is thy righteousness made; The best robe of heaven He bids thee put on, Oh! could''st thou be better arrayed?

Then doubt not thy welcome since God hath declared There remaineth no more to be done; That once, in the end of the world, He appear''d And completed the work He begun.

But take with rejoicing from Jesus at once The life everlasting He gives, And know, with assurance, thou never can''st die, Since Jesus, thy righteousness, lives.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (36, 'O Jesus, O Jesus', 'Morning light. B.H.B.205 P.M.', 'O JESUS, O Jesus, how vast Thy love to me; I''ll bathe in its full ocean to all eternity; And wending on to glory, this all my song shall be, "I was a guilty sinner, but Jesus died for me."

O Calvary, O Calvary, the thorn-crown and the spear; ''Tis here Thy love, my Jesus, Thy flowing wounds appear; Oh! depths of grace and mercy, to these dear wounds I flee, "I was a guilty sinner, but Jesus died for me."

Adore Him, adore Him, the glorious work is done, The Father will not punish me, ''twas laid upon His Son. "''Tis finished," cried His suffering soul, and I my title see, "I was a guilty sinner, but Jesus died for me."

I''m coming, I''m coming, Lord Jesus, to Thy Throne, A few more fleeting hours and I shall be at home, And when I reach the pearly gates, then I''ll put in this plea â€“ "Admit a ransomed sinner, for Jesus died for me."

In glory, in glory, "for ever with the Lord," I''ll tune my harp and with the saints I''ll sing with loud accord, And as I strike the golden strings, this all my song shall be â€“ "I was a guilty sinner, but Jesus died for me."', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (37, 'I Am So Glad That Our Father in Heaven', 'Jesus loves me. S.S.38. P.M.', 'I AM so glad that our Father in heaven, Tells of His love in the book He has given; Wonderful things in the Bible I see â€“ This is the dearest that Jesus loves me.

I am so glad that Jesus loves me â€“ Jesus loves me, Jesus loves me, I am so glad that Jesus loves me â€“ Jesus loves even me.

Though I forget Him and wander away, Still He doth love me wherever I stray; Back to His dear loving arms do I flee, When I remember that Jesus loves me.

Oh if there''s only one song I can sing, When in His beauty I see the great King, This shall my song in eternity be: "Oh, what a wonder that Jesus loves me!"

Jesus loves me: and I know I love Him, Love brought Him down my poor soul to redeem; Yes, it was love made Him die on the tree, Oh, I am certain that Jesus loves me!

If one should ask of me, how can I tell, Glory to Jesus, I know very well! God''s Holy Spirit with mine doth agree Constantly witnessing Jesus loves me.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (38, 'Jesus of Nazareth Passeth By', 'Jesus of Nazareth. S.S.77. 8''s', 'JESUS! ''tis He who once below Man''s pathway trod, ''mid pain and woe; And burdened ones where''er He came, Brought out their sick, and deaf and lame; The blind rejoiced to hear the cry â€“ "Jesus of Nazareth passeth by."

Again He comes! From place to place His holy footprints we can trace, He passeth at our threshold â€“ nay, He enters â€“ condescends to stay. Shall we not gladly raise the cry â€“ "Jesus of Nazareth passeth by."

Ho! all ye heavy laden, come! Here''s pardon, comfort, rest, and home; Ye wanderers from a Father''s face, Return, accept His proffered grace. Ye tempted ones, there''s refuge nigh â€“ "Jesus of Nazareth passeth by."

But if you still this call refuse, And all His wondrous love abuse, Soon will He sadly from you turn, Your bitter prayer for pardon spurn. "Too late! too late!" will be the cry, â€“ "Jesus of Nazareth has passed by."', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (39, 'Jesus Paid It All', 'Jesus paid it all. S.S.855. P.M.', 'I HEAR the Saviour say â€“ Thy strength indeed is small: Child of weakness, watch and pray â€“ Find in Me thine all in all.

Jesus paid it all â€“ all to Him I owe; Sin had left a crimson stain, He washed me white as snow.

Lord, now, indeed, I find Thy power, and Thine alone, Can change the leper''s spots, And melt the heart of stone.

For nothing good had I Whereby Thy grace to claim, I''ve washed my garments white In the blood of Calv''ry''s Lamb.

When at my Saviour''s call My ransomed soul shall rise, Then "Jesus paid it all" Shall rend the vaulted skies.

And when before the throne I stand in Him complete, I''ll lay my trophies down â€“ All down at Jesus'' feet.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (40, 'Lord to Thee My Heart Ascending', 'Even me. S.S.485 P.M.', 'LORD! to Thee my heart ascending For Thy mercy full and free, Sings its thanks for grace transcending Grace vouchsafed to sinful me â€“ Even me.

Holy Father! who, with yearning Of eternal love, did''st see Hatred in my bosom burning; Thou did''st give Thy Son for me â€“ Even me.

Precious Saviour! Great Redeemer; Praise, eternal praise to Thee! Though so long a wandering sinner, Thou hast kindly welcomed me â€“ Even me.

But I''m lost in joyful wondering, And I say â€“ Oh! can it be That there will be no more sundering ''Twixt my blessed Lord and me â€“ Even me?

Can it be, that I, an alien, Now a child shall ever be? Can it be that, all forgiven, Glory is prepared for me â€“ Even me?

Yes! for Jesus liveth ever, And His blood hath made me free; From His love no foe can sever, For He gave Himself for me â€“ Even me.

Lord! I thank Thee for salvation â€“ Grace so mighty and so free; Take my all in consecration, Glorify Thyself in me â€“ Even me.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (41, 'I Am Trusting in the Cross', 'I am trusting. S.S.477 7''s', 'I AM trusting in the cross, I have full salvation found; Earthly things I count but dross, May Thy grace in me abound. I am trusting, Lord in Thee, Blessed Lamb of Calvary, Lowly at Thy feet I bow, Jesus saves me, saves me now.

Long my heart has sighed for Thee, Long has evil reigned within, But thy blood has cleansed me, Washed me from all stain of sin.

Lord, I give myself to Thee, Hold me with Thy mighty hand; Help me ever, Lord, to be Pilgrim to the better land.

In Thy promises I trust, In Thy precious word confide; I am prostrate in the dust; I with Christ was crucified.

Jesus lives â€“ He fills my soul, Perfected in Him I am; I am every whit made whole, Glory, glory to the Lamb.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (42, 'The Sands of Time are Sinking', 'The sands of time. S.S.975 or B.H.B.190. 7-6 Part I', 'The sands of time are sinking, The dawn of heaven breaks, The summer morn I''ve sighed for, The fair sweet morn awakes; Dark, dark has been the midnight, But dayspring is at hand, And glory, glory dwelleth In Immanuel''s land.

Oh! I am my Beloved''s, And my Beloved''s mine; He brings a poor vile sinner, Into His "house of wine;" I stand upon His merit, I know no safer stand, Not e''en where glory dwelleth In Immanuel''s land.

Oh, Christ! He is the fountain, The deep sweet well of love, The streams on earth I''ve tasted, More deep I''ll drink above; There to an ocean fulness His mercy doth expand; And glory, glory dwelleth In Immanuel''s land.

With mercy and with judgment My web of time He wove, And aye the dews of sorrow Were lustred with His love: I''ll bless the hand that guided, I''ll bless the heart that planned, When throned where glory dwelleth In Immanuel''s land.

The bride eyes not her garment, But her dear bridegroom''s face; I will not gaze at glory, But on the King of Grace â€“ Not at the crown He giveth, But on His pierced hand; The Lamb is all the glory Of Immanuel''s land.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (43, 'I Hear the Words of Love', 'Zurich. B.H.B.252. S.M.', 'I HEAR the words of love; I gaze upon the blood; I see the mighty sacrifice, And I have peace with God.

''Tis everlasting peace, Sure as Jehovah''s name; ''Tis stable as His steadfast throne â€“ For evermore the same.

The clouds may go and come, And storms may sweep the sky; This blood-seal''d friendship changes not, The cross is ever nigh.

My love is oft-times low, My joy still ebbs and flows; But peace with Him remains the same, No change Jehovah knows.

I change â€“ He changes not; My Christ can never die; His love â€“ not mine â€“ the resting place; His truth â€“ not mine â€“ the tie.

That which can shake the cross May shake the peace it gave, Which tells me Christ has never died, Or never left the grave!

Till then my peace is sure, It will not, cannot yield, Jesus, I know has died and lives â€“ On this firm rock I build.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (44, 'Ours are Peace and Joy Divine', 'Love of Christ. B.H.B.224. P.M.', 'OURS are peace and joy divine, Who are one with Christ, When like branches in the vine â€“ We abide in Christ. As a living grafted shoot Nourished from a hidden root, We may bear all holy fruit Through "The Love of Christ;" Love of Christ â€“ Love of Christ â€“ Clusters grow on every branch, Through "The Love of Christ."

Christian pity moves our heart, Through "the Love of Christ;" Others'' woes pierce like a dart, When there''s love to Christ, Gospel tidings we must tell â€“ Sinners warn to flee from hell â€“ Lure and win â€“ alarm, compel, By "The Love of Christ;" Love of Christ â€“ Love of Christ â€“ Heaven''s ranks we''ll seek to swell, For "The Love of Christ."

We will love with tender care â€“ Knowing love to Christ â€“ Brethren who His image bear â€“ For "the Love of Christ." "Jesus only," shall we know, And our love to all shall flow In His blood-bought Church below, For "The Love of Christ." Love of Christ â€“ Love of Christ â€“ We now love all Christ-like ones For "The Love of Christ."

Now we live and walk by faith, Through "the Love of Christ;" We can triumph over death, One in life with Christ; Rooted, settled, knowing more, Depths and heights of love explore, Till we gain the heavenly shore â€“', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (45, 'Precious Saviour, Thou Hast Saved Me', 'Glory, Jesus saved me. R.S.326. 8-7', 'PRECIOUS Saviour, Thou hast saved me, Thine and only Thine I am; Oh, the cleansing blood has reached me, Glory, glory to the Lamb. Glory, glory, Jesus saved me, Glory, glory, to the Lamb; Oh, the cleansing blood has reached me, Glory, glory to the Lamb.

Long my yearning heart was trying To enjoy this perfect rest, But I gave all trying over, Simply trusting, I was blessed.

Consecrated to Thy service I would live and wait for Thee, Ready for my Master''s coming, Ready â€“ yes, my Lord to see.

Blessed Lord for Thee we''re waiting, With our lamps, outside the door; Till the Bride is with the Bridegroom In the glory evermore.

Yes, we almost hear Thy footfall On the threshold of the door; Come, oh come then, precious Saviour, Take us home for evermore.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (46, 'Praise the Lord Who Died to Save Us', 'Neander. B.H.B.232. 8-7-4', 'PRAISE the Lord, Who died to save us; Praise His ever-gracious name; Praise Him that He lives to bless us, Now and evermore the same. Precious Saviour! We would all Thy love proclaim.

Grace it was, yea, grace abounding Brought Thee down to save the lost; Ye above, His throne surrounding, Praise Him, praise Him, all His Host; Saints adore Him, Ye are they who owe Him most.

We of all His hand created Objects of such grace alone, By eternal love elected, Destined now to share His throne Sing with wonder, Sing of what our Lord hath done.

Praise His name who died to save us; ''Tis by Him His people live; And in Him the Father gave us All that boundless love could give; Life eternal In our Saviour we receive.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (47, 'Look, Ye Saints', 'Crown Him. S.S.127. 8-7-4.', 'LOOK, ye saints, the sight is glorious! See the Man of Sorrows now From the fight returned victorious, Every knee to Him shall bow; Crown Him! Crown Him! Crowns become the Victor''s brow.

Crown the Saviour! angels crown Him, Rich the trophies Jesus brings; In the seat of power enthrone Him, While the vault of heaven rings, Crown Him! Crown Him! Crown the Saviour King of Kings.

Sinners in derision crowned Him, Mocking thus the Saviour''s claim; Saints and angels crowd around Him, Own His title, praise His name: Crown Him! Crown Him! Spread abroad the Victor''s fame.

Hark! those bursts of acclamation! Hark! those loud triumphant chords, Jesus takes the highest station! Oh! what joy the sight affords! Crown Him! Crown Him! King of Kings, and Lord of Lords.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (48, 'Jesus! That Name is Love', 'Nearer my God to Thee. S.S.581.', 'JESUS! that name is love â€“ Jesus, our Lord! Jesus, all names above â€“ Jesus, the Lord! Thou, Lord, our all must be; Nothing that''s good have we; Nothing apart from Thee â€“ Jesus, our Lord!

Thou, Son of God, it was â€“ Jesus, the Lord! Thou gavest Thy life for us â€“ Jesus, our Lord! Great was indeed Thy love, All other loves above; Love Thou did''st clearly prove â€“ Jesus, our Lord!

Righteous alone in Thee â€“ Jesus, the Lord! Thou wilt a refuge be â€“ Jesus, our Lord! Who, then, have we to fear, What trouble, grief, or care; Since Thou art ever near â€“ Jesus, our Lord?

Soon Thou wilt come again â€“ Jesus, our Lord! We shall be happy then â€“ Jesus, our Lord! When Thine own face we see, Then shall we like Thee be; Then evermore with Thee â€“ Jesus, our Lord!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (49, 'Rise, My Soul', 'Rise my soul; or, Gotha. B.H.B.238. 8-7', 'RISE, my soul! behold ''tis Jesus, Jesus fills thy wondering eyes; See Him now in glory seated, Where thy sins no more can rise.

There in righteousness transcendent, Lo, He doth in heaven appear, Shows the Blood of His atonement As thy title to be there.

All thy sins were laid upon Him, Jesus bore them on the tree; God who knew them laid them on Him, And, believing, thou art free.

God now brings thee to His dwelling, Spreads for thee His feast divine, Bids thee welcome, ever telling What a portion there is thine.

In that circle of God''s favour (Circle of the Father''s love), All is rest â€“ and rest for ever â€“ All is perfectness above.

Blessed, glorious word â€“ â€œforeverâ€ Yea, â€œforeverâ€ is the word; Nothing can the ransomed sever, Nought divide them from the Lord.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (50, 'Jesus, I My Cross Have Taken', 'Constancy. B.H.B.330. 8-7', 'JESUS, I my cross have taken, All to leave and follow Thee; Naked, poor, despised, forsaken, Thou, from hence, my all shall be, Perish every fond ambition, All I''ve sought, or hoped, or known, Yet how rich is my condition, God and heaven are still my own.

Let the world despise or leave me, They have left my Saviour, too. Human hearts and looks deceive me; Thou art not, like them, untrue. Oh, ''tis not in grief to harm me, While Thy love is left to me, Oh, ''twere not in joy to charm me, Were that joy unmixed with Thee.

Haste, my soul, from grace to glory, Armed by faith and winged by prayer; Heaven''s eternal day''s before thee, God''s own hand shall guide thee there. Soon shall close thy earthly mission, Soon shall pass thy pilgrim days; Hope shall change to full fruition, Faith to sight, and prayer to praise.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (51, 'Through Thy Precious Body Broken', 'Tenderness. B.H.B.289. P.M.', 'THROUGH Thy precious body broken â€“ inside the veil, Oh, what words to sinners spoken â€“ inside the veil, Precious as the blood that bought us, Perfect as the love that sought us; Holy as the Lamb that brought us â€“ inside the veil.

When we see Thy love unshaken â€“ outside the camp, Scorn''d by man, by God forsaken â€“ outside the camp, Thy lov''d cross alone can charm us! Shame doth now no more alarm us; Glad we follow, nought can harm us â€“ outside the camp.

Lamb of God, through Thee we enter â€“ inside the veil. Cleansed by Thee we boldly venture â€“ inside the veil. Not a stain; a new creation; Ours is such a full salvation; Low we bow in adoration â€“ inside the veil.

Unto Thee the homeless stranger â€“ outside the camp, Forth we hasten, fear no danger â€“ outside the camp. Thy reproach far richer treasure Than all Egypt''s boasted pleasure; Drawn by love that knows no measure â€“ outside the camp.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (52, 'Now in a Song of Grateful Praise', 'Now in a song. R.S.29. or, B.H.B.169. L.M.', 'NOW in a song of grateful praise To my blest Lord my voice I''ll raise; With all the saints I''ll join to tell â€“ My Jesus hath done all things well.

All worlds His glorious power confess, His wisdom all His works express; But oh, His love, what tongue can tell? My Jesus hath done all things well.

How sovereign, wonderful and free, Has been His love to sinful me! He plucked me from the jaws of hell, My Jesus hath done all things well.

And since my soul has known His love, What mercies has He made me prove; Mercies which do all praise excel, My Jesus hath done all things well.

Though many a fiery, flaming dart The tempter levels at my heart, With this I all his rage repel, My Jesus hath done all things well.

And when to that bright world I rise, And join the anthems of the skies, Above the rest this note shall swell, My Jesus hath done all things well.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (53, '''Tis Better On Before', 'Irish. B.H.B.368. C.M.', 'WITH steady pace the pilgrim moves Towards the blissful shore, And sings with cheerful heart and voice "''Tis better on before."

His passage through a desert lies, Where furious lions roar; He takes his staff and smiling says, "''Tis better on before."

When tempted to forsake his God, And give the contest o''er, He hears a voice which says, "Look up! ''Tis better on before."

When stern affliction clouds his cheek, And want stands at the door, Hope cheers him with her sunniest note, "''Tis better on before."

And if on Jordan''s bank he stands, And sees the radiant shore, Bright angels whisper, "Come away! ''Tis better on before."

And so it is, for high in heaven They never suffer more; Eternal calm succeeds the storm. "''Tis better on before."', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (54, 'I Am Waiting for the Dawning', 'Austrian Hymn. B.H.B.81 8-7', 'I AM waiting for the dawning Of the bright and blessed day, When the darksome night of sorrow Shall have vanished far away, When for ever with the Saviour, Far beyond this vale of tears, I shall swell the song of worship Through the everlasting years.

I am looking at the brightness â€“ See, it shineth from afar â€“ Of the clear and joyous beaming Of the â€œBright and Morning Star.â€ Through the dark grey mist of morning Do I see its glorious light; Then away with every shadow Of this sad and weary night.

I am waiting for the coming Of the Lord who died for me; Oh, His words have thrilled my spirit: â€œI will come again for thee.â€ I can almost hear His footfall On the threshold of the door, And my heart, my heart is longing To be with Him evermore.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (55, 'Oh, the Love of Christ is Boundless', 'Scatter seeds of kindness. S.S.(888)12 P.M.', 'OH, the love of Christ is boundless, Broad and long, and deep and high! Every doubt and fear is groundless, Now the word of faith is nigh. Jesus Christ, for my salvation, Came by water and by blood, Clear I stand from condemnation In the risen Son of God. My sins were laid on Jesus, My sins were laid on Jesus, My sins were laid on Jesus When He died on Calvary!

I was "waiting" once for pardon, I was hoping to be saved, "Waiting" though my heart would harden, "Hoping" danger might be braved, When by God''s own truth confounded, I, a sinner, stood confest, Richly, then, His grace abounded - Jesus gave me perfect rest.

Was it weary work believing? Days and weeks and years of toil, Weary work a gift receiving, Who would God''s salvation spoil? No, ''tis faith''s delight to ponder, What the Son of God hath done, On the throne to see Him yonder, Holy, crown''d, the living One!

''Tis not doing, ''tis not praying, ''Tis not weeping saves the soul; God is now His grace displaying; Jesus died to make thee whole. Look to Him, and life-works follow Look to Him without delay, Sinner, look! and e''er to-morrow Thou wilt weep and praise and pray.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (56, 'O Lord Who Now Art Seated', 'Morning Light. B.H.B.205 7-6', 'O LORD, who now art seated Above the heavens on high (The gracious work completed For which Thou cam''st to die). To Thee our hearts are lifted While pilgrims wand''ring here, For Thou alone art gifted Our every weight to bear.

We know that Thou hast bought us, And washed us in Thy blood: We know Thy grace has brought us As kings and priests to God: We know that soon the morning, Long looked for, hasteth near, When we, at Thy returning, In glory shall appear.

O Lord, Thy love''s unbounded! So full, so vast, so free! Our thoughts are all confounded Whene''er we think on Thee: For us Thou cam''st from heaven, For us to bleed and die; That, purchased and forgiven, We might ascend on high.

O let this love constrain us To give our hearts to Thee, Let nothing henceforth pain us, But that which paineth Thee, Our joy, our one endeavour, Through suffering, conflict, shame To serve Thee, gracious Saviour, And magnify Thy name.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (57, 'Free from the Law', 'Free from the Law. S.S.143 P.M.', 'FREE from the law, oh, happy condition! Jesus hath bled, and there is remission; Curs''d by the law, and bruised by the Fall! Christ hath redeemed us once for all. Once for all, O sinner, receive it, Once for all, O brother, believe it, Cling to the Cross, the burden will fall, Christ hath redeemed us once for all.

Now are we free - there''s no condemnation, Jesus provides a perfect salvation, "Come unto Me," oh, hear His sweet call, Come, and He''ll save you once for all.

Children of God, oh, glorious calling, Surely His grace will keep us from falling, Passing from death to life at His call, Blessed salvation once for all.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (58, 'Alas! and Did My Saviour Bleed', 'The blood of Jesus. G.S.31. P.M.', 'ALAS! and did my Saviour bleed? And did my Sovereign die? Would he devote that sacred head For such a worm as I? Oh, the blood of Jesus, the precious blood of Jesus, Oh, the blood of Jesus, it cleanseth from all sin.

Was it for crimes that I have done, He groaned upon the tree? Amazing pity! grace unknown! And love beyond degree!

Well might the sun in darkness hide And shut his glories in, When Christ the mighty Maker died For man, the creature''s sin.

Well might I hide my blushing face While His dear cross appears; Dissolve my heart in thankfulness, And melt mine eyes to tears.

But drops of grief can ne''er repay The debt of love I owe! Here, Lord, I give myself away, ''Tis all that I can do.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (59, 'Jesus is Our Shepherd', 'Goshen. B.H.B.109. 6-5', 'JESUS is our Shepherd, wiping every tear Folded in His bosom, what have we to fear? Only let us follow whither He doth lead, To the thirsty desert or the dewy mead.

Jesus is our Shepherd; well we know His voice; How its gentlest whisper makes our hearts rejoice; Even when He chideth, tender is its tone, None but He shall guide us, we are His alone.

Jesus is our Shepherd; for the sheep He bled! Every lamb is sprinkled with the blood He shed; Then on each He setteth His own secret sign, "They that have My Spirit, these," saith He, "are Mine."

Jesus is our Shepherd; guarded by His arm, Though the wolves may raven, none can do us harm; If we tread death''s valley, dark with fearful gloom, We will fear no evil, victors o''er the tomb.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (60, 'When I Survey the Wondrous Cross', 'Hamburg. R.S.573 or, Mason. B.H.B.322. L.M.', 'When I survey the wondrous Cross On which the Prince of Glory died, My richest gain I count but loss, And pour contempt on all my pride.

Forbid it, Lord, that I should boast, Save in the cross of Christ, my God; All the vain things that charm me most I sacrifice them to His blood.

See from His head, His hands, His feet, Sorrow and love flow mingled down; Did e''er such love and sorrow meet, Or thorns compose so rich a crown?

Were the whole realm of nature mine, That were an offering far too small: Love so amazing, so divine, Demands my heart, my life, my all.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (61, 'When He Cometh', 'When He cometh. R.S.659.', 'WHEN He cometh, when He cometh, To make up His jewels, All His jewels, precious jewels, His loved and His own.

Like the stars of the morning, His bright crown adorning, They shall shine in their beauty, bright gems for His crown.

He will gather, He will gather The gems for His kingdom! All the pure ones, all the bright ones, His loved and His own.

Little children, little children, Who love their Redeemer, Are the jewels, precious jewels, His loved and His own.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (62, 'Have Ye Counted the Cost', 'Resolution. B.H.B.66. P.M.', 'HAVE ye counted the cost, Have ye counted the cost, Ye warriors of the Cross? Are ye fixed in your heart for your Master''s sake, To suffer all earthly loss? Can you bear the scoff of the worldly-wise, As ye pass by pleasure''s bower, To watch with your Lord on the mountain top Through the dreary midnight hour?

Ye may drink of His cup! Ye may drink of His cup! And in His baptism share! Ye shall not fail, if ye tread in His steps, His blood-stained cross to bear! But count ye the cost, oh! count ye the cost! That ye be not unprepared! And know ye the strength that alone can stand In the conflict ye have dared!

In the power of His might! In the power of His might! Who was made through weakness strong. Ye shall overcome in the fearful fight! And sing His victory song! By the "Blood of the Lamb," by the "Blood of the Lamb," By the faithful witness word; Not loving your lives unto death for Him, Ye shall triumph with your Lord.

Oh! the banner of love! Oh! the banner of love! It will cost you a pang to hold! But ''twill float in triumph the field above Though your heart''s-blood stains its folds! Ye may count the cost! ye may count the cost Of all this world''s vain show; But the riches of Christ ye cannot count, His love ye cannot know!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (63, 'The Love that Jesus Had for Me', 'More than tongue can tell. B.H.B.282.', 'The love that Jesus had for me, To suffer on the cruel tree; That I a ransomed soul might be, Is more than tongue can tell! His love is more than tongue can tell! His love is more than tongue can tell! The love that Jesus had for me, Is more than tongue can tell!

The bitter sorrow that He bore, And oh, that crown of thorns He wore, That I might live for evermore, Is more than tongue can tell!

The peace I have in Him, my Lord, Who pleads before the throne of God, The merits of His precious blood, Is more than tongue can tell!

The joy that comes when He is near, The rest He gives so free from fear, The hope in Him, so bright and clear, Is more than tongue can tell!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (64, 'A Little Talk with Jesus', 'A little talk. Old S.V.310. P.M.', 'A LITTLE talk with Jesus, How it smoothes the rugged road! How it seems to help me onward When I faint beneath my load; When my heart is crushed with sorrow And my eyes with tears are dim, There''s nought can yield me comfort Like a little talk with Him.

I tell Him I am weary, And I fain would be at rest, That I''m daily, hourly longing For a home upon His breast! And He answers me so sweetly, In tones of tenderest love â€“ "I am coming soon to take thee To my happy home above."

Ah! this is what I''m wanting, His blessÃ¨d face to see; And I''m not afraid to say it, I know He''s wanting me; He gave His life a ransom To make me all His own; And He can''t forget His promise To me, His purchased one.

I cannot live without Him, Nor would I if I could; He is my daily portion, My medicine and my food; He''s altogether lovely, None can with Him compare, The chief among ten thousand, The fairest of the fair.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (65, 'I Left it All with Jesus', 'I left it all. B.H.B.94. P.M.', 'I LEFT it all with Jesus, long ago, All my sins I brought Him, and my woe, When by faith I saw Him on the tree, Heard His still small whisper, "''Tis for thee;" From my heart the burden rolled away - happy day.

I leave it all with Jesus, for He knows How to steal the bitter from life''s woes; How to gild the tear-drop with his smile, Make the desert garden bloom awhile: When my weakness leaneth on His might, all seems light.

I leave it all with Jesus day by day; Faith can firmly trust Him, come what may, Hope has dropped her anchor, found her rest In the calm sure haven of His breast; Love esteems it heaven to abide at His side.

Oh! leave it all with Jesus, drooping soul, Tell not half the story, but the whole, Worlds and worlds are hanging on His hand, Life and death are waiting His command: Yet His tender bosom makes thee room - Oh, come home.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (66, 'Oh! I Am Happy All the Day', 'Oh, I have got good news. R.S.307 L.M.D.', 'OH! I am happy all the day Since Jesus washed my sins away; In my old ways no joy I see, ''Tis now the Christ of God for me. The Christ of God for me, for me, The Lamb who died on Calvary; The Christ of God for me, for me, Let this my song for ever be.

In earth''s vain joys I find no charm Although they ask me what''s the harm; I tell them that by Calvary''s tree The world is crucified to me.

My old companions think me queer And wonder why I have no fear Of judgement and eternity. Ah, no! for Christ has set me free.

The world and its vain songs no more Can fill the heart they filled before, And since my Jesus reigns within, The song that''s ever new I sing.

And thus I wait till He shall come, And He Himself shall take me home To sing through all eternity, The Christ of God for me, for me!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (67, 'Christ Has Died Upon the Tree', 'The Bleeding Lamb. R.S.ch.no.20. P.M.', 'Christ has died upon the tree; Hallelujah to the Lamb! Come and praise the Lord with me, Glory to the Bleeding Lamb! The Lamb, the Lamb, the Bleeding Lamb; I love the sound of Jesus'' name; It sets my spirit in a flame: Glory to the Bleeding Lamb!

I know my sins are all forgiven, Hallelujah to the Lamb! And I am on my way to heaven, Glory to the Bleeding Lamb!

His blood has washed my sins away, Hallelujah to the Lamb! And I can sing as well as pray, Glory to the Bleeding Lamb!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (68, 'What a Friend We Have in Jesus', 'What a Friend. S.S.319. 8-7', 'What a Friend we have in Jesus, All our sins and griefs to bear; What a privilege to carry Everything to God in prayer! Oh! what peace we often forfeit, Oh! what needless pain we bear, All because we do not carry Everything to God in prayer.

Have we trials and temptations? Is there trouble anywhere? We should never be discouraged, Take it to the Lord in prayer. Can we find a friend so faithful, Who will all our sorrows share? Jesus knows our every weakness â€“ Take it to the Lord in prayer.

Blessed Jesus, Thou hast promised Thou wilt all our burdens bear; May we ever, Lord, be bringing All to Thee in earnest prayer. Soon in glory, bright, unclouded, There will be no need for prayer; Rapture, praise, and endless worship Shall be our sweet portion there.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (69, 'I Will Sing of My Redeemer', 'My Redeemer. S.S.896 or B.H.B.102. 8-7', 'I WILL sing of my Redeemer, And His wondrous love to me; On the cruel cross He suffered, From the curse to set me free. Sing, oh, sing of my Redeemer, With His blood He purchased me; On the cross He sealed my pardon, Paid the debt and made me free!

I will tell the wondrous story, How my lost estate to save, In His boundless love and mercy, He the ransom freely gave.

I will praise my dear Redeemer, His triumphant power I''ll tell; How the victory He giveth, Over sin, and death, and hell.

I will sing of my Redeemer, And His heavenly love to me; He from death to life hath brought me, Son of God, with Him to be.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (70, 'Our Lord is Now Rejected', 'The Crowning Day. S.S.176, or B.H.B.223. P.M.', 'OUR Lord is now rejected And by the world disowned, By the many still neglected, And by the few enthroned, But soon He''ll come in glory! The hour is drawing nigh, For the crowning day is coming, By-and-by. Oh, the crowning day is coming, Is coming by-and-by! When our Lord shall come in "power" And "glory" from on high! Oh the glorious sight will gladden Each waiting, watchful eye, In the crowning day that''s coming By-and-by.

The heav''ns shall glow with splendour, But brighter far than they, The saints shall shine in glory, As Christ shall them array: The beauty of the Saviour Shall dazzle every eye, In the crowning day that''s coming By-and-by.

Our pain shall then be over; We''ll sin and sigh no more, Behind us all of sorrow, And nought but joy before: A joy in our Redeemer, As we to Him are nigh, In the crowning day that''s coming By-and-by.

Let all that look for, "hasten" The coming joyful day, By earnest consecration, To walk the narrow way: By gathering in the lost ones, For whom our Lord did die, For the crowning day that''s coming By-and-by.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (71, 'Stop, Thou Heavy-Laden Stranger', 'My Father knows. B.H.B.83. 8-7-8-5', 'STOP, thou heavy-laden stranger, In thy dark benighted road; Thou art in the path of danger, And it leads from God. Clouds and darkness are around thee; Great and many are thy foes; Satan with his chain has bound thee, This the Saviour knows.

Jesus'' loving heart yearns o''er thee And His arms would thee embrace; See what wondrous love and glory Beam in His dear face! He can meet thy soul so wretched, And can heal thy deepest woes; Lo! His hand is still outstretched, This His own word shows.

Come, saith Jesus, come unto Me, Lean thy head upon My breast; Peace sweet peace I will speak to thee, And give perfect rest; As the Shepherd I will feed thee Where the tender pastures grow, And by living waters lead thee, Safe from every foe.

Then "within the veil" for ever Thou shalt worship and adore, Soon to pass beyond the river, To fair Canaan''s shore. Nothing more shall then distress thee In that land of sweet repose; Jesus stands engaged to bless thee This Jehovah knows.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (72, 'There is No Name So Sweet on Earth', 'The Sweetest Name S.S.108. P.M.', 'THERE is no name so sweet on earth, No name so sweet in heaven, The name before His wondrous birth, To Christ the Saviour given. We love to sing around the King, And hail Him blessÃ¨d Jesus; For there''s no word ear ever heard, So dear, so sweet, as JESUS.

His human name they did proclaim, When Abraham''s Son they sealed Him, The name that still, by God''s good will, "Deliverer" reveals Him.

And when He hung upon the tree, They wrote His name above Him, That all might see the reason we For evermore must love Him.

At God''s right hand exalted now, It God His Father pleases, That every knee to Him should bow, And own their Lord is JESUS.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (73, 'Oh! Jesus Let Thy Mercy Throw', 'The Gate Ajar. S.S.372. P.M.', 'OH! Jesus let Thy mercy throw Its guardian shadows o''er me, Protect me while I''m here below, And bring me safe to glory.

I''m weaker than a bruisÃ¨d reed, I cannot do without Thee; I want Thee in each hour of need, I''ll want thee when in glory.

And though my efforts here to praise Are often cold and lowly, A nobler, sweeter song I''ll raise With all Thy saints in glory; I''ll cast my trophies at Thy feet, I''ll worship and adore Thee, Whose precious blood has made me meet To dwell with God in glory.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (74, 'Repeat the Story O''er and O''er', 'The half was never S.S.665. P.M.', 'REPEAT the story o''er and o''er, Of grace so full and free; I love to hear it more and more Since grace has rescued me. The half was never told, The half was never told, Of grace divine, so wonderful, The half was never told.

Of peace I only knew the name, Nor found my soul its rest, Until the voice of Jesus came To calm my troubled breast.

My highest place is lying low At my Redeemer''s feet; No real joy on earth I know But in His service sweet.

And oh! what rapture shall it be, With all the saints above, To sing through all eternity The wonders of His love.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (75, 'There Were Ninety and Nine', 'The Ninety and Nine S.S.97. P.M.', 'THERE were ninety and nine that safely lay In the shelter of the fold; But one was out on the hills away, Far off from the gates of gold; Away on the mountains wild and bare, Away from the tender Shepherd''s care.

"Lord, thou hast here Thy ninety and nine, Are they not enough for Thee?" But the Shepherd made answer, "This of Mine Has wandered away from me; And although the road be rough and steep, I go to the desert to find my sheep."

But none of the ransomed ever knew How deep were the waters crossed; Nor how dark was the night that the Lord passed thro'' Ere he found His sheep that was lost. Out in the desert He heard its cry â€“ Sick and helpless and ready to die.

"Lord, whence are those blood-drops all the way That mark out the mountain''s track?" "They were shed for the one who had gone astray Ere the Shepherd could bring him back." "Lord, whence are Thy hands so rent and torn?" "They are pierced to-night by many a thorn."

And all through the mountains thunder- riven, And up from the rocky steep, There arose a cry to the gate of heaven, "Rejoice! I have found my sheep!" And the angels echoed around the throne, "Rejoice! for the Lord brings back His own."', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (76, '''Twill Not Be Long', '''Twill not be long. S.S.840 P.M.', '''Twill not be long â€“ our journey here; Each broken sigh and falling tear Will soon be gone, and all will be A cloudless sky, a waveless sea. Roll on . . . dark stream! We dread not thy foam; The pilgrim is longing for Home, Sweet Home!

''Twill not be long! the yearning heart May feel its every hope depart, And grief be mingled with its song: We''ll meet again, ''Twill not be long!

Though sad we mark the closing eye Of those we loved in days gone by, Yet sweet in death their latest song â€“ "We''ll meet again, ''Twill not be long!"

These chequered wilds, with thorns o''erspread, Through which our way so oft is led â€“ This march of time, if faith be strong, Will end in bliss! ''Twill not be long!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (77, 'Go Work in My Vineyard', 'Go work. S.S.(888)4. P.M.', '"Go work in my vineyard:" there''s plenty to do; The harvest is great and the labourers are few; There''s weeding and fencing, and clearing of roots, And ploughing, and sowing, and gathering the fruits. There are foxes to take, there are wolves to destroy, All ages and ranks I can fully employ; I''ve sheep to be tended and lambs to be fed; The lost must be gathered, the weary ones led. Go work in My vineyard; there''s plenty to do; The harvest is great, and the labourers are few.

"Go work in My vineyard:" I claim thee as Mine, With blood did I buy thee and all that is thine â€“ Thy time and thy talents, thy loftiest powers, Thy warmest affections, thy sunniest hours, I willingly yielded My kingdom for thee, The song of archangels, to hang on the tree, In pain and temptation, in anguish and shame, I paid thy full ransom; My purchase I claim.

"Go work in My vineyard:" oh, work while ''tis day. The bright hours of sunshine are hastening away, And night''s gloomy shadows are gath- ering fast; Then the time for our labour shall ever be past. Begin in the morning and toil all the day; Thy strength I''ll supply, and thy wages I''ll pay; And blessed, thrice blessed, the diligent few, Who finish the labour I''ve given them to do.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (78, 'For the Bread and for the Wine', 'Evelyn. B.H.B.49. 7:7-7-6', 'FOR the bread and for the wine, For the pledge that seals Him mine, For the words of love divine, We give Thee thanks, O Lord.

Only bread and only wine, Yet to faith the solemn sign Of the heavenly and divine! We give Thee thanks, O Lord.

For the words that turn our eye To the cross of Calvary, Bidding us in faith draw nigh, We give Thee thanks, O Lord.

For the words that tell of home, Pointing us beyond the tomb, "Do ye this until I come," We give Thee thanks, O Lord.

For that coming here foreshown, For that day to man unknown, For the glory and the throne, We give Thee thanks, O Lord.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (79, 'To God Be the Glory', 'To God be the glory. S.S.23. 11''s', 'TO God be the glory, great things He hath done! So loved He the world, that He gave us His son; Who yielded His life an atonement for sin, And opened the life gate that all may go in: Praise the Lord, praise the Lord, let the earth hear His voice! Praise the Lord, praise the Lord, let the people rejoice! Oh, come to the Father, through Jesus the Son, And give Him the glory, great things He hath done.

O perfect redemption, the purchase of blood; To every believer the promise of God; The vilest offender who truly believes That moment from Jesus a pardon receives.

Great things He hath taught us, great things He hath done, And great our rejoicing through Jesus the Son; But purer and higher, and greater will be Our wonder, our transport, when Jesus we see.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (80, 'Have You on the Lord Believed?', 'More to follow. S.S.865. P.M.', 'Have you on the Lord believed? Still there''s more to follow; Of His grace have you received? Still there''s more to follow; Oh, the grace the Father shows! Still there''s more to follow; Freely He His grace bestows, Still there''s more to follow.

More and more, more and more, Always more to follow; Oh, His matchless, boundless love, Still there''s more to follow.

Have you felt the Saviour near? Does His blessed presence cheer? Oh, the love that Jesus shows, Freely He His love bestows!

Have you felt the Spirit''s power, Falling like the gentle shower? Oh! the power the Spirit shows! Freely He His power bestows.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (81, 'Almost Persuaded', 'Almost Persuaded. S.S.452. P.M.', '"ALMOST persuaded" - now to believe; "Almost persuaded" - Christ to receive. Seems now some soul to say, "Go, Spirit, go Thy way, Some more convenient day On Thee I''ll call."

"Almost persuaded," - come, come today; "Almost persuaded," - turn not away, Jesus invites you here, Angels are lingering near, Prayers rise from hearts so dear; O wanderer, come!

"Almost persuaded" - harvest is past! "Almost persuaded" - doom comes at last! "Almost" cannot avail; "Almost" is but to fail; Sad, sad, that bitter wail - "Almost" - but lost.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (82, 'Is God for Me?', 'Theodulph. B.H.B.9. or Aurelia. B.H.B.197. 7-6', 'IS God for me? I fear not, Though all against me rise; When I call on Christ my Saviour, The host of evil flies. My friend, the Lord Almighty, And He who loves me, God! What enemy shall harm me, Though coming as a flood?

I know it â€“ I believe it â€“ I say it fearlessly â€“ That God, the Highest, Mightiest, For ever loveth me. At all times, in all places, He standeth by my side: He rules the battle''s fury, The tempest and the tide.

A Rock that stands for ever Is Christ, my Righteousness, And there I stand unfearing In everlasting bliss; No earthly thing is needful To this my life from heaven, And nought of love is worthy Save that which Christ has given.

There is no condemnation. There is no hell for me. The torment and the fire My eyes shall never see. For me there is no sentence, For me death hath no sting, Because the Lord who loves me Shall shield me with His wing.

My soul with joy upleapeth, Grief cannot linger there. She singeth high in glory, Amid the sunshine fair; The sun that shines upon me Is Jesus and His love; The fountain of my singing Is deep in heaven above.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (83, 'O Joy of the Justified', 'Mighty love. B.H.B. 186. P.M.', 'O JOY of the justified, joy of the free, I''m washed in that crimson tide open for me. In Christ, my Redeemer, rejoicing I stand, And point to the prints of the nails in His hand. O sing of His mighty love, mighty to save.

O Jesus, the crucified, Jesus is mine. Tho'' once a lost sinner, yet now I am thine; In conscious salvation, I sing of His grace, Who lifts now upon me the smile of His face.

O Jesus, my Saviour, I''ll still sing of Thee, Yes, sing of Thy precious blood poured out for me; And when in the mansions of glory above, I''ll praise and adore Thine unchangeable love.

O ye who are guilty and wretched within, Who feel the sad burden and sorrow of sin, O look unto Jesus, however impure, No wound hath the soul that His blood cannot cure.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (84, 'Lord Jesus, Friend Unfailing', 'Munich B.H.B. 131 7-6-D', 'LORD JESUS, Friend unfailing, How dear Thou art to me! Are cares or fears assailing? I find my strength in Thee. Why should my feet grow weary Of this my pilgrim way? Rough though the path and dreary, It ends in perfect day.

Nought, nought I count as pleasure, Compared, O Christ, with Thee, Thy sorrow without measure Earn''d peace and joy for me! I love to own, Lord Jesus, Thy claims o''er me divine, Bought with Thy blood most precious, Whose can I be but Thine?

What fills my heart with gladness? ''Tis Thy abounding grace. Where can I look in sadness, But, Saviour, on Thy face? My all is Thy providing â€“ Thy love can ne''er grow cold; In Thee, my Refuge, hiding â€“ No good wilt Thou withhold.

O wordly pomp and glory, Your charms are spread in vain! I''ve heard a sweeter story. I''ve found a truer gain: Where Christ a place prepareth, There is my loved abode; There shall I gaze on Jesus, There shall I dwell with God!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (85, 'Yet There is Room', 'Yet there is room. S.S.429 P.M.', 'YET there is room! The Lamb''s bright hall of song With its fair glory beckons thee along; Room, room, still room: oh, enter, enter now!

Pass in, pass in! that banquet is for thee; That cup of everlasting love is free.

All heaven is there: all joy! go in, go in; The angels beckon thee the prize to win.

Louder and sweeter sounds the loving call; Come lingerer, come; enter that festal hall.

Ere night that gate may close and seal thy doom; Then the last low, long cry â€“ "No room, no room! No room, no room!" Oh, woeful cry â€“ "No room!"', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (86, 'O Christ, in Thee My Soul Hath Found', 'None but Christ. S.S.853 or B.H.B.178. C.M.D.', 'O CHRIST, in Thee my soul hath found, And found in Thee alone, The peace, the joy I sought so long, The bliss till now unknown.

Now none but Christ can satisfy, None other name for me: There''s love, and life, and lasting joy, Lord Jesus, found in Thee!

I sighed for rest and happiness, I yearned for them, not Thee; But while I passed my Saviour by His love laid hold on me.

I tried the broken cisterns, Lord, But ah! the waters failed! E''en as I stooped to drink they fled, And mocked me as I wailed.

The pleasures lost I sadly mourned, But never wept for Thee, Till grace the sightless eyes received, Thy loveliness to see.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (87, 'The Great Physician', 'The Great Physician. S.S.89. P.M.', 'THE great Physician now is near, The sympathising Jesus; He speaks the drooping heart to cheer; Oh, hear the voice of Jesus.

Sweetest note in seraph song, Sweetest name on mortal tongue, Sweetest carol ever sung, Jesus, blessed Jesus.

Your many sins are all forgiven: O, hear the voice of Jesus; Go on your way in peace to heaven, And wear a crown with Jesus.

All glory to the risen Lamb, I now believe in Jesus; I love the blessed Saviour''s name; I love the name of Jesus.

His name dispels my guilt and fear, No other name but Jesus; Oh, how my soul delights to hear The precious name of Jesus.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (88, 'A Long Time I Wandered', 'I know He is mine. S.S.846. or Whiter than snow. R.S.156 P.M.', 'A LONG time I wandered in darkness and sin, And wondered if ever the light would shine in; I heard Christian friends speak of raptures divine, And I wished â€“ how I wished â€“ that their Saviour were mine. I wished He were mine, yes, I wished He were mine, I wished â€“ how I wished â€“ that their Saviour were mine.

I heard the glad gospel of â€œgood-will to men,â€ I read â€œWHO SOEVERâ€ again and again, I said to my soul, â€œCan that promise be thine?â€ And then began hoping that Jesus was mine. I hoped He was mine, yes, I hoped He was mine, And then began hoping that Jesus was mine.

Oh, mercy surprising! He saves even me! â€œThy portion for ever,â€ He says, â€œwill I be;â€ On His word I am resting â€“ assurance divine â€“ I''m hoping no longer, I know He is mine. I know He is mine, yes, I know He is mine, I''m hoping no longer â€“ I know He is mine.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (89, 'When Peace Like a River', 'It is well. S.S.901 or, B.H.B.324 P.M.', 'WHEN peace, like a river, attendeth my way, When sorrows, like sea-billows roll; Whatever my lot, Thou hast taught me to know It is well, it is well with my soul. It is well with my soul, It is well, it is well with my soul.

Though Satan should buffet, though trials should come, Let this blest assurance control, That Christ hath regarded my helpless estate, And hath shed His own blood for my soul.

My sin â€“ oh, the bliss of this glorious thought â€“ My sin â€“ not in part, but the whole, Is nailed to His cross; and I bear it no more; Praise the Lord, praise the Lord, O my soul!

For me be it Christ, be it Christ hence to live; If Jordan above me should roll, No pang shall be mine, for in death as in life Thou wilt whisper Thy peace to my soul.

But, Lord, ''tis for Thee, for Thy coming we wait, The sky, not the grave, is our goal; Oh, trump of the angel! Oh, voice of the Lord! Blessed hope! blessed rest of my soul!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (90, 'Oh, Think of the Home Over There', 'Over there. S.S.942. P.M.', 'OH, think of the home over there, By the side of the river of light, Where the saints all so sinless and fair, Are rob''d in their garments of white. Over there, over there â€“ Oh, think of the home over there.

Oh, think of the friends over there, Who before us the journey have trod; Of the songs that they breathe on the air, In their home in the palace of God.

My Saviour is now over there, There my kindred and friends are at rest: Then, away from my sorrow and care, Let me fly to the land of the blest.

I''ll soon be at home over there, For the end of my journey I see; Many dear to my heart over there Are watching and waiting for me.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (91, 'Hark! Hark! Hark!', 'Jesus died for me. E.H.B.147. P.M.', 'HARK! hark! hark! ''Tis a message of mercy free; O sinner, thy crimson sins are dark But Jesus has died for thee.

Look! look! look! Oh, look to the blood-stained tree; Thy sins are entered in God''s own book, But Jesus has died for thee.

Come! come! come! ''Twas Jesus who rescued me, He healeth the leper, the lame, the dumb, O sinner, He died for thee.

Haste! haste! haste! Delay not from death to flee; Oh, wherefore the moments in madness waste, When Jesus is calling thee?

Now! now! now! Tomorrow too late may be; O sinner, with tears of contrition bow, Confessing, "He died for me."', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (92, 'There is a Door Stands Open Wide', 'The Gate ajar. S.S.372. P.M.', 'THERE is a door stands open wide, And through its portals gleaming A radiance from the throne of light, The God of love revealing. Oh depth of mercy, can it be that door was opened wide for me? For me â€“ for me â€“ was opened wide for me?

Christ is the door to heaven for all Who seek through Him salvation; The rich and poor, the great and small, Of every tribe and nation.

Press onward, then, though foes may frown, While mercy''s door is open; Accept the cross, and win the crown, Love''s everlasting token.

Beyond the river''s brink we''ll lay The cross that here is given, And bear the crown of life away, And love Him more in Heaven.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (93, 'Behold, What Love', 'What manner of love. S.S.21. P.M.', 'BEHOLD, what love, what boundless love The Father hath bestowed On sinners lost, that we should be Now called the sons of God.

â€œBehold . . . what manner of love . . . what manner of love the Father hath bestowed upon us, that we . . . that we should be called . . . should be called the sons of God.â€

No longer far from Him, but now By â€œprecious bloodâ€ made nigh; Accepted in the â€œWell-beloved,â€ Near to God''s heart we lie.

What we in glory soon shall be, It doth not yet appear; But when our precious Lord we see, We shall His image bear.

With such a blessed hope in view, We would more holy be â€“ More like our risen glorious Lord, Whose face we soon shall see.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (94, 'I Have a Saviour', 'I am praying. S.S.350. P.M.', 'I HAVE a Saviour â€“ He''s pleading in glory â€“ So precious though earthly enjoy- ments be few; And now He is watching in tenderness o''er me; But oh, that my Saviour were your Saviour too! For you I am praying â€“ I''m praying for you.

I have a rest â€“ and the earnest is given â€“ Though now for a time ''tis concealed from my view; ''Tis life everlasting â€“ ''tis Jesus â€“ ''tis heaven; And oh, dearest friend, let me meet you there too; For you I am praying â€“ I''m praying for you.

I have a peace â€“ and its â€œcalm as a riverâ€ â€“ A peace that the friends of the world never knew; My Saviour alone is its Author and Giver; But oh, could I know it was given to you! For you I am praying â€“ I''m praying for you.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (95, 'Fade, Fade, Each Earthly Joy', 'Jesus is mine. S.S.1045. P.M.', 'FADE, fade, each earthly joy; Jesus is mine! Break every tender tie; Jesus is mine: Dark is the wilderness, Earth has no resting place; Jesus alone can bless, Jesus is mine!

Tempt not my soul away; Jesus is mine! Here would I ever stay; Jesus is mine! Perishing things of clay, Born but for one brief day, Pass from my heart away; Jesus is mine!

Farewell ye dreams of night; Jesus is mine! Lost in this dawning Light; Jesus is mine! All that my soul has tried Left but a dismal void; Jesus has satisfied; Jesus is mine!

Farewell mortality; Jesus is mine! Welcome eternity; Jesus is mine! Welcome, O loved and blest, Welcome, sweet scenes of rest, Welcome, my Saviour''s breast; Jesus is mine!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (96, 'Jesus the Water of Life Will Give', 'The water of life. S.S.354. P.M.', 'JESUS the water of life will give, Freely, freely, freely; Jesus the water of life will give, Freely to those who trust Him.

Come to that fountain, oh drink and live, Freely, freely, freely; Come to that fountain, oh, drink and live, Flowing for those that trust Him.

The Spirit and the Bride say, Come; freely, freely, freely; And He that is thirsty, let him come and drink of the water of life. The fountain of life is flowing, flowing, freely flowing; The fountain of life is flowing, is flowing for you and for me.

Jesus has promised a home in heaven, Treasures unfading will there be given.

Jesus has promised a robe of white: Kingdoms of glory and crowns of light.

Jesus has promised eternal day, Pleasures that never shall pass away.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (97, 'Jesus, Thy Precious Blood Alone', 'Rock of Ages. E.H.B.52. P.M.', 'JESUS, Thy precious blood alone Did for my many sins atone; For He''s taken my feet from the mire and the clay, And has set them on the Rock of Ages.

And Thou from sin hast set me free, O Glory, Christ has died for me.

I know my sins are all forgiven, And I am on my way to heaven.

Now will I tell to sinners round What a dear Saviour I have found.

I''ll point to the Redeemer''s blood, And say, "Behold the way to God."', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (98, 'Hark! ''Tis the Watchman''s Cry', 'Happy land. B.H.B.64. P.M.', 'HARK! ''tis the watchman''s cry, Wake, brethren, wake! â€“ Jesus, our Lord is nigh â€“ Wake, brethren, wake! Sleep is for sons of night, Ye are children of the light, Yours is the glory bright! â€“ Wake, brethren, wake!

Call to each waking band, Watch, brethren, watch! Clear is our Lord''s command! â€“ Watch, brethren, watch! Be ye as men that wait Always at the Master''s gate, E''en though He tarry late! Watch, brethren, watch!

Hear we the shepherd''s voice, Pray, brethren, pray! Would ye His heart rejoice? Pray, brethren, pray! Sin calls for constant fear, Weakness needs the strong one near, Long as ye struggle here! Pray, brethren, pray!

Heed we the steward''s call, Work, brethren, work! There''s room enough for all! Work, brethren, work! This vineyard of the Lord Constant labour will afford, Yours is a sure reward! Work, brethren, work!

Now sound the final chord, Praise, brethren, praise! Thrice holy is our Lord, Praise, brethren, praise! What more befits the tongues Soon to lead the angels'' songs, While heaven the note prolongs â€“ Praise, brethren, praise!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (99, 'One There is Above All Others', 'Oh, how He loves. B.H.B.213. P.M.', 'ONE there is above all others â€“ Oh, how He loves! His is love beyond a brother''s â€“ Oh, how He loves! Earthly friends may fail and leave us, One day soothe, the next day grieve us, But this friend will ne''er deceive us â€“ Oh, how He loves!

''Tis eternal life to know Him â€“ Oh, how He loves! Think, oh, think how much we owe Him â€“ Oh, how He loves! With His precious blood He bought us, In the wilderness He sought us, To His fold He safely brought us â€“ Oh, how He loves!

We have found a friend in Jesus â€“ Oh, how He loves! ''Tis His great delight to bless us â€“ Oh, how He loves! How our hearts delight to hear Him, Bid us dwell in safety near Him! Why should we distrust or fear Him? â€“ Oh, how He loves!

Through His name we are forgiven â€“ Oh, how He loves! Backward shall our foes be driven â€“ Oh, how He loves! Best of blessings He''ll provide us, Nought but good shall e''er betide us, Safe to glory He will guide us â€“ Oh, how He loves!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (100, 'Call Them In', 'Call them in. S.S.391, 8-7', '"Call them in" â€“ the poor and wretched, Sin-stained wanderers from the fold! Peace and pardon freely offer; Can you weigh their worth with gold? "Call them in!" â€“ the weak, the weary, Laden with the doom of sin; Bid them come and rest in Jesus, He is waiting â€“ "Call them in."

"Call them in" â€“ the Jew, the Gentile, Bid the strangers to the feast; "Call them in!" â€“ the rich, the noble, From the highest to the least. Forth the Father runs to meet them, He hath all their sorrows seen; Robe and ring, and royal sandals, Wait the lost ones â€“ "Call them in!"

"Call them in!" â€“ the mere professors, Slumbering, sleeping on hell''s brink; Nought of life are they possessors, Yet of safety vainly think; Bring them in â€“ the careless scoffers, Pleasure-seekers of the earth; Tell of God''s most gracious offers, And of Jesus'' priceless worth.

"Call them in!" â€“ the broken-hearted, Cowering ''neath the brand of shame; Speak love''s message low and tender â€“ "''Twas for sinners Jesus came." See! the shadows lengthen round us, Soon the day-dawn will begin; Can you leave them lost and lonely? Christ is coming â€“ "Call them in!"', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (101, 'Rejoice, Ye Saints', 'Rapture. B.H.B.240. P.M.', 'REJOICE, ye saints, the time draws near When Christ will in the clouds appear, And for His people call. Trim your lamps and be ready for the midnight cry.

The trumpet sounds! through earth and sky Resounds the solemn midnight cry â€“ "Behold the Bridegroom comes!"

The Lord will come to claim His own, And on each faithful one a crown Of life He will bestow.

And then with rapture infinite Saints cast their crowns down at His feet, And crown Him King of kings.

Come, brethren all, and let us try To warn poor sinners, and to cry â€“ "Behold the Bridegroom comes!"

Oh, sinner, ere it be too late, Flee thou to mercy''s open gate, And join Christ''s waiting band.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (102, 'I Am a Stranger Here', 'I''m going home B.H.B.82. P.M.', 'I AM a stranger here, No home, no rest I see; Not all men count most dear Can win a sigh from me â€“ I''m going home!

Jesus! Thy home is mine, And I Thy Father''s child; With hopes and joys divine, The world''s a weary wild â€“ I''m going home!

Home! oh, how soft and sweet It thrills upon my heart; Home! where the brethren meet, And never, never part â€“ I''m going home!

Home where the Bridegroom takes The purchase of His love; Home! where the Father waits To welcome her above â€“ I''m going home!

And when the world looks cold, Which did my Lord revile, A Lamb within the fold, I can look up and smile â€“ I''m going home!

When earth''s elusive charms Would snare my pilgrim feet, I''ll fly to Jesus arms, And yet again repeat â€“ I''m going home!

Ah, gently, gently lead Along the painful way; Bid every word and deed, And every look to say â€“ I''m going home!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (103, 'Awake, My Soul', 'Loving kindness S.S.251. L.M.', 'AWAKE, my soul, with joyful lays, And sing thy great Redeemer''s praise; He justly claims a song from thee, His loving-kindness, oh, how free!

He saw me ruined in the Fall, Yet loved me notwithstanding all; He saved me from my lost estate, His loving-kindness, oh, how great!

Though numerous hosts of mighty foes, Though earth and hell its way oppose, He safely leads His church along. His loving-kindness, oh, how strong!

When trouble, like a gloomy cloud, Has gathered thick and thundered loud, He with His church has ever stood, His loving-kindness, oh, how good!

Soon shall we mount, and soar away To the bright world of endless day, And sing with rapture and surprise His loving-kindness in the skies.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (104, 'Unto the Lamb', 'St. Magnus. B.H.B.308. C.M.', 'UNTO the Lamb that once was slain Be endless honours paid! Salvation, glory, joy remain Forever on Thy head.

Thou hast redeemed our souls with blood â€“ Hast set the pris''ners free; Hast made us kings and priests to God, And we shall reign with Thee.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (105, 'I Gave My Life for Thee', 'Once I was dead in sin. S.S.78. P.M.', '"I GAVE My life for thee; My precious blood I shed, That thou mightst ransomed be, And quickened from the dead. I gave My life for thee: What hast thou given for Me?

"I spent long years for thee In weariness and woe, That an eternity Of joy thou mightest know. I spent long years for thee: Hast thou spent one for Me?

"My Father''s home of light, My rainbow circled throne, I left for earthly night, For wanderings sad and lone. I left it all for thee: Hast thou left aught for Me?

"I suffered much for thee â€“ More than thy tongue can tell Of bitterest agony â€“ To rescue thee from hell. I suffered much for thee: What canst thou bear for Me?

"And I have brought to thee, Down from My home above, Salvation full and free, My pardon and my love. Great gifts I brought to thee: What hast thou brought to Me?"

Oh, let thy life be given, Thy years for Him be spent; World-fetters all be riven, And joy with suffering blent. Bring thou thy worthless all, Follow thy Saviour''s call.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (106, 'According to Thy Gracious Word', 'St. Agnes. B.H.B.5. C.M.', 'ACCORDING to thy gracious word, In meek humility, This will I do, my dying Lord â€“ I will remember Thee.

Thy body broken for my sake My bread from heaven shall be; Thy testamental cup I take, And thus remember Thee.

Gethsemane can I forget? Or there Thy conflict see, Thine agony and blood-like sweat, And not remember Thee?

When to the cross I turn mine eyes And rest on Calvary, O Lamb of God, my sacrifice! I must remember Thee.

Remember Thee and all Thy pains, And all Thy love to me; Yea, while a breath â€“ a pulse remains, Will I remember Thee.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (107, 'Revive Thy Work, O Lord', 'Revive, revive. A.H.B.221 P.M.', 'REVIVE Thy work, O Lord! Thy mighty arm make bare; Speak with the voice that wakes the dead, And make Thy people hear. Revive Thy work, O Lord, And give refreshing showers; The glory shall be all Thine own The blessing shall be ours.

Revive Thy work, O Lord! Disturb this sleep of death; Quicken the smould''ring embers now By Thine almighty breath.

Revive Thy work, O Lord! Create soul-thirst for Thee: And hung''ring for the bread of life, Oh, may our spirits be.

Revive Thy work, O Lord! Exalt Thy precious name; And by the Holy Ghost our love For Thee and Thine inflame.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (108, 'Hark! Hark! Hear the Glad Tidings', 'Glad Tidings. B.H.B.327.', 'HARK! hark! hear the glad tidings, soon, soon Jesus will come, Robed, robed in honour and glory to gather His ransomed ones home Yes, yes! oh, yes! to gather His ransomed ones home.

Joy, joy, sound it more loudly, sing, sing, glory to God! Soon, soon, Jesus is coming, publish the tidings abroad. Yes, yes! oh, yes! publish the tidings abroad.

Bright, bright, seraphs attending, shouts, shouts filling the air, Down, down, swiftly from heaven, Jesus our Lord will appear. Yes, yes! oh, yes! Jesus our Lord will appear.

Now, now, through a glass darkly, shine, shine visions to come, Soon, soon we shall behold Him, cloudless and bright in our home. Yes, yes! oh, yes! cloudless and bright in our home.

Long, long have we been waiting, who, who love His blest name; Now, now we are delighting, Jesus is near to proclaim. Yes, yes! oh, yes! Jesus is near to proclaim.

Still, still rest on the promise, cling, cling fast to His word, Wait, wait, if He should tarry, we''ll patiently wait for the Lord. Yes, yes! oh, yes! we''ll patiently wait for the Lord.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (109, 'I Know There''s a Bright and a Glorious Land', 'I know there''s a bright R.S.167. P.M.', 'I KNOW there''s a bright and a glorious land Away in the heavens high, Where all the redeemed shall with Jesus dwell â€“ Will you be there and I?

In robes of white o''er the street of gold, Beneath a cloudless sky, They''ll walk in the light of their Father''s love â€“ Will you be there and I?

From every kingdom of earth they come, To raise their anthems high; Their harps will never be there unstrung â€“ Will you be there and I?

If we trust the loving Saviour now, Who died on Calvary, When He gathers His children in that bright home, Then you''ll be there and I!

If we are sheltered by the Cross, And through the blood brought nigh, Out utmost gain we''ll count but loss, Since you''ll be there and I.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (110, 'I Once Was a Stranger to Grace and to God', 'Go, bury thy sorrow. R.S.564. 11''s', 'I ONCE was a stranger to grace and to God, I knew not my danger, I felt not my load; Though friends spoke in rapture of Christ on the tree, "Jehovah Tsidkenu" was nothing to me.

Like tears from the daughters of Zion that roll, I wept when the waters went over His soul; Yet thought not that my sins had nail''d to the tree "Jehovah Tsidkenu": ''twas nothing to me.

When free grace awoke me, by light from on high, Then legal fears shook me, I trembled to die; No refuge nor safety in self could I seeâ€” "Jehovah Tsidkenu" my Saviour must be.

My terrors all vanished; before the sweet name, My guilty fears banish''d, with boldness I came To drink at the fountain, life-giving and free; "Jehovah Tsidkenu" is all things to me.

E''en treading the valley, the shadow of death, This "watchword" should rally my faltering breath; For if from life''s fever my God sets me free, "Jehovah Tsidkenu" my death-song shall be.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (111, 'Praise Ye the Lord', 'Old Winchester. B.H.B.236. C.M.', '"PRAISE ye the Lord," again, again, The Spirit strikes the chord; Nor toucheth He our hearts in vain; We praise, we praise the Lord.

"Rejoice in Him," again, again, The Spirit speaks the word; And faith takes up the happy strain, Our joy is in the Lord.

"Stand fast in Christ," ah, yet again, He teaches all the band: Our best endeavours are in vain, In Christ alone we stand.

"Clean every whit," Thou saidst it, Lord; Shall one suspicion lurk? Thine, surely, is a faithful word, And Thine a finished work.

For ever be the glory given To Thee, O Lamb of God! Our every joy in earth, in Heaven, We owe it to Thy blood.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (112, 'To Calvary, Lord', 'St. Paul. B.H.B.305. C.M.', 'TO Calv''ry, Lord, in spirit now Our weary souls repair, To dwell upon Thy dying love, And taste its sweetness there.

Sweet resting-place of every heart That feels the plague of sin, Yet knows that deep mysterious joy, The peace of God within.

There through Thine hour of deepest woe, Thy suff''ring spirit passed: Grace there its wondrous vict''ry gained, And love endured its last.

Dear suffering Lamb! Thy bleeding wounds, With cords of love divine, Have drawn our willing hearts to Thee, And linked our life with Thine.

Our longing eyes would fain behold That bright and blessed brow, Once wrung with bitterest anguish, wear Its crown of glory now.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (113, 'We''ll Sing of the Shepherd', 'David. B.H.B.318. 3''s', 'WE''LL sing of the Shepherd that died, That died for the sake of the flock; His love to the utmost was tried, But firmly endured as a rock.

When blood from a victim must flow, This Shepherd by pity was led To stand between us and the foe, And willingly die in our stead.

Our song, then, for ever shall be Of the Shepherd who gave Himself thus; No subject''s so glorious as He, No theme so affecting to us.

We''ll sing of such subjects alone; None other our tongues shall employ, Till fully His love becomes known, In yonder bright regions of joy.

How good is the God we adore, Our faithful unchangeable Friend; His love is as great as His power, And knows neither measure or end.

''Tis Jesus the First and the Last, Whose Spirit shall guide us safe home; We''ll praise Him for all that is past, And trust Him for all that''s to come.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (114, 'Down Life''s Dark Vale', 'When Jesus comes. S.S.(888)22. P.M.', 'DOWN life''s dark vale we wander, Till Jesus comes. We watch and wait and wonder, Till Jesus comes. Oh, let my lamp be burning, When Jesus comes; For Him my soul be yearning, When Jesus comes.

All joy His loved ones bringing â€“ When Jesus comes. All praise through heaven ringing â€“ When Jesus comes. All beauty bright and vernal â€“ When Jesus comes. All glory, grand, eternal â€“ When Jesus comes.

No more heart pangs nor sadness, All peace and joy and gladness, All doubts and fears will vanish, All gloom His face will banish.

He''ll know the way was dreary, He''ll know the feet grew weary, He''ll know what griefs oppressed me; Oh, how His arm will rest me.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (115, 'God Loved the World of Sinners Lost', 'Wondrous love. S.S.17. P.M.', 'GOD loved the world of sinners, lost And ruined by the Fall; Salvation full, at highest cost, He offers free to all.

Oh, ''twas love, ''twas wondrous love! The love of God to me; It brought my Saviour from above To die on Calvary.

E''en now by faith I claim Him mine, The risen Son of God; Redemption by His death I find, And cleansing through the blood.

Love brings the glorious fulness in, And to the saints makes known The blessed rest from inbred sin, Through faith in Christ alone.

Believing souls rejoicing go; There shall to you be given A glorious foretaste here below Of endless life in heaven.

Of victory now o''er Satan''s power Let all the ransomed sing; And triumph now in every hour, Through Christ the Lord, our King.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (116, 'From Whence This Fear and Unbelief', 'Meribah. B.H.B.51 P.M.', 'FROM whence this fear and unbelief, If God, my Father, put to grief His spotless Son for me? Can He, the righteous judge of men, Condemn me for that debt of sin, Which, Lord, was charged to Thee?

Complete atonement Thou hast made, And to the utmost farthing paid; Whate''er Thy people owed; How, then, can wrath on me take place, Now standing in God''s righteousness, And sprinkled by Thy blood?

If Thou hast my discharge procured, And freely in my place endured The whole of wrath divine, Payment God will not twice demand, First at my bleeding Surety''s hand, And then again at mine.

Turn, then, my soul, unto thy rest, The merits of thy great High Priest Speak peace and liberty! Trust in His efficacious blood, Nor fear thy banishment from God, Since Jesus died for thee!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (117, 'For Ever with the Lord', 'Montgomery. B.H.B.48. S.M.D.', 'FOR ever with the Lord, Amen, so let it be; Life from the dead is in that word; ''Tis immortality. Here in the body pent, absent from Him I roam, Yet nightly pitch my moving tent a day''s march nearer home.

My Father''s house on high, Home of my soul how near, At times, to faith''s far-seeing eye Thy golden gates appear!

My thirsty spirit faints To reach the land I love, The bright inheritance of saints, Jerusalem above.

For ever with the Lord; Father if ''tis Thy will, The promise of that faithful word E''en here to me fulfil.

Knowing as I am known, How shall I love that word, And oft repeat before the throne, For ever with the Lord.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (118, 'Happy They Who Trust in Jesus', 'Anticipation. B.H.B.231. 8-7-4.', 'HAPPY they who trust in Jesus, Sweet their portion is, and sure; When the foe on others seizes, He will keep His own secure. Happy people! Happy, though despised and poor.

Since His love and mercy found us, We are precious in His sight; Thousands now may fall around us, Thousands more be put to flight; But His presence Keeps us safe by day and night.

Lo, our Saviour never slumbers; Ever watchful is His care, Though we cannot boast of numbers, In His strength secure we are; Sweet their portion Who our Saviour''s kindness share.

As the bird beneath her feathers Guards the object of her care, So the Lord His children gathers, Spreads His wings and hides them there; Thus protected, All their foes they boldly dare.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (119, 'Behold the Lamb of God', 'A few more years. R.S.259 S.M.D.', 'BEHOLD the Lamb of God, Who bore a vile world''s sin, Look unto Him and be thou saved; The promise takes thee in. For God so loved the world, He gave His only Son That whosoever Him believes, eternal woe should shun.

More marr''d than any man''s, The Saviour''s visage see; Was ever sorrow like to His, Endured on Calvary?

Gaze on His thorn-wreathed brow, Behold the crimson tide Flow from His head, His hands, His feet, And from His pierced side.

Oh, hear that startling cry! What can its meaning be: "My God, my God, oh, why hast Thou In wrath forsaken Me?"

Oh, ''twas because our sins On Him by God were laid; He, who Himself had never sinned, For sinners, sin was made.

Thus sin He "put away", Thus justice satisfied; And sinners all who Jesus trust Through Him are justified.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (120, 'Simply Trusting Every Day', 'Trusting Jesus. B.H.B.248. 7''s', 'SIMPLY trusting every day; Trusting though a stormy way; Even when my faith is small â€“ Trusting Jesus, that is all. Trusting Him while life shall last, Trusting Him till earth is past, Till within the jasper wall â€“ Trusting Jesus, that is all.

Brightly doth His spirit shine Into this poor heart of mine; While He leads I cannot fall â€“ Trusting Jesus, that is all.

Singing, if my way is clear; Praying, if my path is drear; If in danger, for Him call â€“ Trusting Jesus, that is all.

Trusting as the moments fly, Trusting as the days go by, Trusting Him whate''er befall â€“ Trusting Jesus, that is all.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (121, 'I Heard the Voice of Jesus Say', 'Evan. B.H.B.8 or, Drink to me only. C.M.', 'I HEARD the voice of Jesus say, "Come unto Me and rest; Lay down, thou weary one, lay down Thy head upon My breast." I came to Jesus as I was â€“ Weary, and worn, and sad; I found in Him a resting place, And He has made me glad.

I heard the voice of Jesus say, "Behold I freely give The living water â€“ thirsty one, Stoop down and drink, and live." I came to Jesus and I drank Of that life-giving stream; My thirst was quenched, my soul revived, And now I live in Him.

I heard the voice of Jesus say, "I am this dark world''s light; Look unto Me, thy morn shall rise, And all thy day be bright." I looked to Jesus, and I found In Him my star, my sun; And in the Light of Life I''ll walk Till travelling days are done.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (122, 'When I Was Sinking Down', 'Come ye that fear. R.S.328. P.M.', 'WHEN I was sinking down, with my soul, When I was sinking down, with my soul, When I was sinking down Beneath God''s righteous frown, Christ laid aside His crown, for my soul, for my soul, Christ laid aside His crown, for my soul.

Oh! see Him crucified for my soul, Blood gushing from His side; It was for thee He died; Oh, my soul.

What wondrous love was this, for my soul â€“ That the Lord of life and bliss Would stoop to death''s abyss, for my soul.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (123, 'I Need Thee Every Hour', 'I need Thee. S.S.577. P.M.', 'I NEED Thee every hour, Most gracious Lord; No tender voice like Thine Can peace afford. I need Thee, oh, I need Thee, Every hour I need Thee; Oh, bless me now, my Saviour, I come to Thee.

I need Thee every hour â€“ Stay Thou near by; Temptations lose their power When Thou art nigh.

I need Thee every hour, In joy or pain, Come quickly and abide Or life is vain.

I need Thee every hour; Teach me Thy will, And Thy rich promises In me fulfil.

I need Thee every hour, Most Holy One; For I am Thine indeed, Thou blessed Son.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (124, 'Come, Every Soul by Sin Oppressed', 'Only trust Him S.S.392. P.M.', 'COME, every soul by sin oppressed, There''s mercy with the Lord; And He will surely give you rest, By trusting in His word. Only trust Him! only trust Him! Only-trust Him now! He will save you! He will save you! He will save you now!

For Jesus shed His precious blood Rich blessings to bestow; Plunge now into that crimson flood That washes white as snow.

Yes, Jesus is the Truth, the Way That leads you unto rest; Believe in Him without delay, And you are fully blest.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (125, 'Jesus, Lover of My Soul', 'Hollingside. R.S.428 or, Martyn. B.H.B.119. 7s', 'JESUS, lover of my soul, Let me to Thy bosom fly, While the nearer waters roll, While the tempest still is high. Hide me, O my Saviour hide, Till the storm of life is past! Safe into the haven guide, Oh, receive my soul at last.

Other refuge have I none, Hangs my helpless soul on Thee, Leave, oh, leave me not alone, Still support and comfort me.

All my trust on Thee is stayed, All my help from Thee I bring; Cover my defenceless head With the shadow of Thy wing.

Plenteous grace with Thee is found, Grace to cover all my sin; Let the healing streams abound; Make me, keep me pure within. Thou of life the fountain art, Freely let me take of Thee; Spring Thou up within my heart, Rise to all eternity.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (126, 'Am I a Soldier of the Cross', 'A soldier of the cross. S.S.672. C.M.', 'AM I a soldier of the cross â€“ A follower of the Lamb? And shall I fear to own His cause, Or blush to speak His name?

In the Name, the precious Name, Of Him who died for me; By grace I''ll win the promised crown, Whate''er my cross may be.

Must I be carried to the skies On flowery beds of ease, While others fought to win the prize And sailed through raging seas?

Are there no foes for me to face? Must I not stem the flood? Is this vile world a friend to grace, To help me on to God?

Since I must fight if I would reign, Increase my courage, Lord; I''ll bear the toil, endure the pain, Supported by Thy Word.

Thy saints, in all this glorious war, Shall conquer, though they''re slain, They view the triumph from afar, And shall with Jesus reign.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (127, 'No Scene So Grand', 'Here at the Cross. R.S.276. P.M.', 'NO scene so grand, no spot half so dear, Dear as the cross. No time so sweet, nor so joyous as here, Here at the cross. Here is salvation, forgiveness, and rest, Here all are beckoned to hasten to rest, Here I am safest, happiest and best, Here at the cross.

Here I discovered my sins were forgiven Here at the cross; Here I obtained a title to heaven, Here at the cross. Here I''m refreshed as onward I go, Here every blessing experienced I owe; Here I can smile both in sorrow and woe, Here at the cross.

Self-righteous men in works vainly trust, Give me the cross. Structures like theirs will crumble to dust, Not so the cross. Merit disclaiming â€“ this anchor''s my stay, Here I''ll remain â€“ and beneath it I''ll pray; Of it I''ll sing for ever and aye! Sing of the cross.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (128, 'Just as I Am', 'Just as I am. S.S.473. or, B.H.B.333. L.M.', 'JUST as I am without one plea, But that Thy blood was shed for me, And that Thou bid''st me come to Thee â€“ O Lamb of God, I come, I come!

Just as I am â€“ poor, wretched, blind: Sight, riches, healing of the mind, Yea, all I need in Thee to find, O Lamb of God, I come, I come!

Just as I am Thou wilt receive, Wilt welcome, pardon, cleanse, relieve! Because Thy promise I believe â€“ O Lamb of God, I come, I come!

Just as I am â€“ Thy love unknown Has broken every barrier down; Now to be Thine, yea Thine alone, O Lamb of God, I come, I come!', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (129, 'Around Thy Grave, Lord Jesus', 'Heber. B.H.B.13 7-6', 'AROUND Thy grave, Lord Jesus â€“ Thine empty grave, we stand; With hearts all full of praises, to keep Thy bless''d command; By faith our souls rejoicing, to trace Thy path of love. Thro'' death''s dark angry billows up to Thy throne above.

Lord Jesus! we remember the travail of Thy soul, When in Thy love''s deep pity the waves did o''er Thee roll; Baptized in death''s cold waters, for us Thy blood was shed; For us the Lord of Glory was numbered with the dead.

O Lord, Thou now art risen, Thy travail all is o''er; For sin Thou once hast suffered â€“ Thou liv''st to die no more! Sin, death, and hell are vanquished by Thee the Church''s Head; And lo! we share Thy triumphs, Thou First-born from the dead.

Into Thy death baptized, we own with Thee we died; With Thee, our Life, are risen, and in Thee glorified. From sin, the world, and Satan, we''re ransomed by Thy blood, And now would walk as strangers, alive, with Thee to God.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (130, 'O What a Saviour is Jesus the Lord', 'Hiding in Thee. S.S.519. or, Ring the bell. as No 227.', 'O WHAT a Saviour is Jesus the Lord! Well might His name by His saints be adored! He has redeemed them from hell by His blood, Saved them for ever, and brought them to God.

Jesus the Saviour is mighty to save, Jesus has triumphed o''er death and the grave.

Now in the glory, He waits to impart Peace to the conscience, and joy to the heart; Waits to be gracious, to pardon and heal All who their sin and their wretchedness feel.

Thousands have fled to His spear- pierced side, Welcome they all have been, none are denied; Weary and laden, they all have been blest, Joyfully now in the Saviour they rest.

Come then, poor sinners, no longer delay, Come to the Saviour, come now while you may; So shall your peace be eternally sure, So shall your happiness ever endure.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (131, 'Settled for Ever', 'Settled for ever. E.H.B.116. P.M.', 'SETTLED for ever, sin''s tremendous claim, Glory to Jesus, blessed be His name, No part-way measures doth His grace provide, Finished the work was, when the Saviour died, Settled for ever, sin''s tremendous claim, Glory to Jesus, blessed be His name.

Settled for ever, fear not then to trust Thy soul upon Him, even as thou must; On Calvary''s mountain all thy sins were met; Settled for ever all that grievous debt.

Settled for ever, let no doubt or fear Mix with thy love, nor in thy robe appear One single thread of thine own right- eousness, We are complete in Him who came to bless.

Settled for ever, yes, no work of thine, Nor tears nor sorrow, add to grace divine; God says, â€œI blot out every sin and stain, And I will remember them no more again.â€', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
insert into public.hymns (hymn_number, title, tune, lyrics, language, category, is_public)
values (132, 'Lamb of God, When We Behold Thee', 'What a Friend. B.H.B.317. 8-7', 'LAMB of God, when we behold Thee Lowly in the manger laid; Wandering as a homeless stranger In the world Thy hands had made; When we see Thee in the garden, In Thine agony of blood, At Thy grace we are confounded â€“ Holy, spotless Lamb of God!

When we see Thee as the victim, Nailed to the accursed tree, For our guilt and folly stricken, All our judgment borne by Thee; Lord! we learn with hearts adoring, Thou hast loved us unto blood; Glory, glory, everlasting, Be to Thee, Thou Lamb of God!

Lamb of God! Thou now art seated High upon Thy Father''s throne; All Thy gracious work completed, All Thy mighty victory won; Every knee in heaven is bending To the Lamb for sinners slain, Every voice and harp is swelling, "Worthy is the Lamb to reign."

Lord, in all Thy power and glory, Still Thy thoughts and eyes are here, Watching o''er Thy ransomed people, To Thy gracious heart so dear! Thou for us art interceding, Everlasting is Thy love; And a blessed rest preparing In our Father''s house above.

Lamb of God! Thou soon in glory Wilt to this sad earth return; All Thy foes shall quake before Thee, All that now despise Thee, mourn; Soon Thy saints shall rise to meet Thee, With Thee in Thy kingdom reign; Thine the praise, and Thine the glory, Lamb of God, for sinners slain.', 'en', 'gospel_hymn_book', true)
on conflict (category, hymn_number) where hymn_number is not null
do update set
  title = excluded.title,
  tune = excluded.tune,
  lyrics = excluded.lyrics,
  language = excluded.language,
  category = excluded.category,
  is_public = excluded.is_public;
commit;
